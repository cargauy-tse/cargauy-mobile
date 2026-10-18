import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/repositories/repositorio_guias.dart';
import '../../../data/repositories/repositorio_vehiculos.dart';
import '../../../domain/models/error_sincronizacion.dart';
import '../../../domain/models/guia.dart';
import '../../../domain/models/vehiculo.dart';
import '../../../domain/use_cases/abrir_ruta_en_mapas.dart';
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

/// Una guía con su vehículo. Ambos se leen de la base local; el vehículo se
/// refresca al abrir la pantalla.
@riverpod
class DetalleGuiaViewModel extends _$DetalleGuiaViewModel {
  StreamSubscription<Vehiculo?>? _vehiculo;

  @override
  DetalleGuiaState build(String guiaId) {
    final guia = ref
        .watch(repositorioGuiasProvider)
        .observarGuia(guiaId)
        .listen(_alCambiarGuia);
    ref.onDispose(() {
      guia.cancel();
      _vehiculo?.cancel();
    });
    return const DetalleGuiaState();
  }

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

  /// `false` si no hay app de mapas que pueda abrir la ruta.
  Future<bool> abrirRutaEnMapas() async {
    final guia = state.guia;
    if (guia == null) return false;
    return ref.read(abrirRutaEnMapasProvider)(guia.ubicacionDestino);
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
