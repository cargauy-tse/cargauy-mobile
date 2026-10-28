import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/repositories/repositorio_eventos.dart';
import '../../../data/repositories/repositorio_guias.dart';
import '../../../data/repositories/repositorio_rutas.dart';
import '../../../data/repositories/repositorio_vehiculos.dart';
import '../../../domain/models/enums_evento.dart';
import '../../../domain/models/enums_guia.dart';
import '../../../domain/models/error_sincronizacion.dart';
import '../../../domain/models/evento_viaje.dart';
import '../../../domain/models/guia.dart';
import '../../../domain/models/ruta_guia.dart';
import '../../../domain/models/vehiculo.dart';
import '../../../utils/reloj.dart';
import '../../../utils/result.dart';

part 'detalle_guia_view_model.freezed.dart';
part 'detalle_guia_view_model.g.dart';

/// Qué mostrar en la sección del vehículo.
enum EstadoVehiculo {
  /// La guía no tiene vehículo asignado.
  sinAsignar,

  /// No está en caché y todavía no falló el request.
  cargando,
  disponible,

  /// No está en caché y no se pudo traer.
  noDisponible,
}

/// Por qué no se puede iniciar el viaje de una guía.
enum ImpedimentoInicio {
  /// El chofer ya tiene otro viaje en curso.
  otraGuiaEnCurso,

  /// Todavía no llegó el día de salida.
  fechaFutura,
}

@freezed
abstract class DetalleGuiaState with _$DetalleGuiaState {
  const factory DetalleGuiaState({
    /// `null` antes de la primera lectura o si la guía ya no está.
    Guia? guia,
    @Default(false) bool guiaLeida,

    /// `null` mientras no esté en caché.
    Vehiculo? vehiculo,

    /// Si ya se leyó el vehículo de la base local.
    @Default(false) bool vehiculoLeido,

    /// Error del último intento de traer el vehículo.
    ErrorSincronizacion? errorVehiculo,

    /// En orden cronológico, incluidos los que faltan enviar.
    @Default([]) List<EventoViaje> eventos,

    /// Id de la guía con el viaje en curso, sea esta u otra.
    String? guiaEnCursoId,
    @Default(EstadoRuta.noCacheada()) EstadoRuta ruta,

    /// Guardando el inicio o el fin (puede esperar unos segundos por la
    /// ubicación).
    @Default(false) bool registrando,
  }) = _DetalleGuiaState;

  const DetalleGuiaState._();

  EstadoVehiculo get estadoVehiculo {
    if (vehiculo != null) return EstadoVehiculo.disponible;
    if (guia?.vehiculoId == null) return EstadoVehiculo.sinAsignar;
    if (vehiculoLeido && errorVehiculo != null) {
      return EstadoVehiculo.noDisponible;
    }
    return EstadoVehiculo.cargando;
  }
}

/// Una guía con su vehículo y sus eventos. Se leen de la base local; el
/// vehículo y los eventos se refrescan al abrir la pantalla.
@riverpod
class DetalleGuiaViewModel extends _$DetalleGuiaViewModel {
  StreamSubscription<Vehiculo?>? _vehiculo;

  @override
  DetalleGuiaState build(String guiaId) {
    final guia = ref
        .watch(repositorioGuiasProvider)
        .observarGuia(guiaId)
        .listen(_alCambiarGuia);
    final enCurso = ref
        .watch(repositorioGuiasProvider)
        .observarGuiaEnCurso()
        .listen((g) => state = state.copyWith(guiaEnCursoId: g?.id));
    final repositorioEventos = ref.watch(repositorioEventosProvider);
    final eventos = repositorioEventos
        .observarEventos(guiaId)
        .listen((e) => state = state.copyWith(eventos: e));
    // Sin conexión se ven los guardados.
    unawaited(repositorioEventos.refrescar(guiaId));
    final repositorioRutas = ref.watch(repositorioRutasProvider);
    final ruta = repositorioRutas
        .observarRuta(guiaId)
        .listen((r) => state = state.copyWith(ruta: r));
    // Por si el encargado modificó la guía desde que se guardó.
    unawaited(repositorioRutas.refrescar(guiaId));
    ref.onDispose(() {
      guia.cancel();
      enCurso.cancel();
      eventos.cancel();
      ruta.cancel();
      _vehiculo?.cancel();
    });
    return const DetalleGuiaState();
  }

  /// `null` si se puede iniciar el viaje (o la guía todavía no se leyó).
  ImpedimentoInicio? get impedimentoInicio {
    final guia = state.guia;
    if (guia == null) return null;
    final enCurso = state.guiaEnCursoId;
    if (enCurso != null && enCurso != guiaId) {
      return ImpedimentoInicio.otraGuiaEnCurso;
    }
    // La fecha es la medianoche local del día de salida: se puede iniciar
    // desde ese día, también si ya pasó.
    final ahora = ref.read(relojProvider)();
    if (guia.fecha.isAfter(DateTime(ahora.year, ahora.month, ahora.day))) {
      return ImpedimentoInicio.fechaFutura;
    }
    return null;
  }

  /// Registra el inicio del viaje; `false` si no se pudo guardar, si la guía
  /// no está pendiente o si [impedimentoInicio] no lo permite.
  Future<bool> iniciarViaje() async {
    if (state.guia?.estado != EstadoGuia.pendiente) return false;
    if (impedimentoInicio != null) return false;
    return _registrar(TipoEvento.inicio);
  }

  /// Registra el fin del viaje; `false` si no se pudo guardar.
  Future<bool> finalizarViaje() => _registrar(TipoEvento.fin);

  Future<bool> _registrar(TipoEvento tipo) async {
    if (state.registrando) return false;
    state = state.copyWith(registrando: true);
    final resultado = await ref
        .read(repositorioEventosProvider)
        .registrar(guiaId: guiaId, tipo: tipo);
    if (ref.mounted) state = state.copyWith(registrando: false);
    return resultado is Ok;
  }

  /// Quita un evento rechazado de la lista.
  Future<void> descartarEvento(String id) =>
      ref.read(repositorioEventosProvider).descartarRechazado(id);

  /// Vuelve a pedir el vehículo; si está en caché se sigue mostrando.
  Future<void> refrescarVehiculo() async {
    final id = state.guia?.vehiculoId;
    if (id == null) return;
    // El estado vuelve a "cargando" mientras se reintenta.
    state = state.copyWith(errorVehiculo: null);
    final resultado = await ref
        .read(repositorioVehiculosProvider)
        .refrescar(id);
    // Si mientras tanto cambió el vehículo de la guía, este resultado ya no
    // corresponde.
    if (!ref.mounted || state.guia?.vehiculoId != id) return;
    state = state.copyWith(
      errorVehiculo: switch (resultado) {
        Error(:final ErrorSincronizacion error) => error,
        Error() => const ErrorSincronizacion(
          TipoErrorSincronizacion.desconocido,
        ),
        Ok() => null,
      },
    );
  }

  void _alCambiarGuia(Guia? guia) {
    final vehiculoAnterior = state.guia?.vehiculoId;
    final primeraLectura = !state.guiaLeida;
    state = state.copyWith(guia: guia, guiaLeida: true);
    final vehiculoId = guia?.vehiculoId;
    if (!primeraLectura && vehiculoId == vehiculoAnterior) return;

    _vehiculo?.cancel();
    _vehiculo = null;
    state = state.copyWith(
      vehiculo: null,
      vehiculoLeido: false,
      errorVehiculo: null,
    );
    if (vehiculoId == null) return;
    _vehiculo = ref
        .read(repositorioVehiculosProvider)
        .observarVehiculo(vehiculoId)
        .listen(
          (v) => state = state.copyWith(vehiculo: v, vehiculoLeido: true),
        );
    unawaited(refrescarVehiculo());
  }
}
