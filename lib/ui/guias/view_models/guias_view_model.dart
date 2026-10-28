import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/repositories/repositorio_empresas.dart';
import '../../../data/repositories/repositorio_guias.dart';
import '../../../data/repositories/repositorio_rutas.dart';
import '../../../data/repositories/repositorio_vehiculos.dart';
import '../../../domain/models/empresa.dart';
import '../../../domain/models/enums_guia.dart';
import '../../../domain/models/error_sincronizacion.dart';
import '../../../domain/models/guia.dart';
import '../../../utils/result.dart';

part 'guias_view_model.freezed.dart';
part 'guias_view_model.g.dart';

@freezed
abstract class GuiasState with _$GuiasState {
  const factory GuiasState({
    /// Si es la lista del historial (finalizadas y no realizadas) y no la de
    /// las vigentes.
    @Default(false) bool historicas,

    /// `null` hasta la primera lectura de la base local.
    List<Guia>? guias,
    @Default([]) List<Empresa> empresas,

    /// Filtro activo; `null` muestra las de todas las empresas.
    String? empresaSeleccionada,

    /// Guías por id de empresa, sin aplicar el filtro.
    @Default({}) Map<String, int> cantidadPorEmpresa,
    @Default(false) bool refrescando,

    /// Error del último refresco; los datos locales se siguen mostrando.
    ErrorSincronizacion? error,

    /// `null` si nunca se refrescó con éxito.
    DateTime? ultimaSincronizacion,
  }) = _GuiasState;

  const GuiasState._();

  /// Guías de todas las empresas.
  int get cantidadTotal => cantidadPorEmpresa.values.fold(0, (a, b) => a + b);

  /// [guias] agrupadas por estado, en el orden en que se muestran. Dentro de
  /// cada grupo se mantiene el orden de la base (por fecha). Sin grupos
  /// vacíos.
  List<SeccionGuias> get secciones {
    final porEstado = <EstadoGuia, List<Guia>>{};
    for (final guia in guias ?? const <Guia>[]) {
      (porEstado[guia.estado] ??= []).add(guia);
    }
    return [
      for (final estado
          in historicas ? _ordenSeccionesHistorial : _ordenSecciones)
        if (porEstado[estado] case final grupo?) (estado: estado, guias: grupo),
    ];
  }
}

typedef SeccionGuias = ({EstadoGuia estado, List<Guia> guias});

const _ordenSecciones = [
  EstadoGuia.enCurso,
  EstadoGuia.pendiente,
  EstadoGuia.incompleta,
];

const _ordenSeccionesHistorial = [
  EstadoGuia.finalizada,
  EstadoGuia.noRealizada,
];

/// Guías vigentes del chofer o, si [historicas], su historial. Se leen de la
/// base local y se refrescan (las dos listas juntas) al abrir la pantalla, al
/// volver a la app y con pull-to-refresh.
@riverpod
class GuiasViewModel extends _$GuiasViewModel {
  StreamSubscription<List<Guia>>? _guias;

  @override
  GuiasState build({required bool historicas}) {
    final empresas = ref
        .watch(repositorioEmpresasProvider)
        .observarEmpresas()
        .listen(_alCambiarEmpresas);
    final cantidades = ref
        .watch(repositorioGuiasProvider)
        .observarCantidadPorEmpresa(historicas: historicas)
        .listen((c) => state = state.copyWith(cantidadPorEmpresa: c));
    final ultima = ref
        .watch(repositorioGuiasProvider)
        .observarUltimaSincronizacion()
        .listen((u) => state = state.copyWith(ultimaSincronizacion: u));
    final ciclo = AppLifecycleListener(onResume: () => unawaited(refrescar()));
    ref.onDispose(() {
      _guias?.cancel();
      empresas.cancel();
      cantidades.cancel();
      ultima.cancel();
      ciclo.dispose();
    });

    _suscribirGuias(null);
    // Después de que build devuelva el estado inicial.
    Future.microtask(refrescar);
    return GuiasState(historicas: historicas);
  }

  Future<void> refrescar() async {
    if (!ref.mounted) return;
    state = state.copyWith(refrescando: true);
    final resultados = await Future.wait([
      ref.read(repositorioGuiasProvider).refrescar(),
      ref.read(repositorioEmpresasProvider).refrescar(),
    ]);
    if (!ref.mounted) return;
    if (resultados.first is Ok<void>) {
      // En segundo plano: no cambia el estado de la pantalla.
      unawaited(ref.read(repositorioVehiculosProvider).precargarFaltantes());
      unawaited(ref.read(repositorioRutasProvider).precargarFaltantes());
    }
    final error = resultados
        .map((r) => r is Error<void> ? r.error : null)
        .whereType<ErrorSincronizacion>()
        .firstOrNull;
    state = state.copyWith(refrescando: false, error: error);
  }

  void seleccionarEmpresa(String? empresaId) {
    if (empresaId == state.empresaSeleccionada) return;
    state = state.copyWith(empresaSeleccionada: empresaId);
    _suscribirGuias(empresaId);
  }

  void _suscribirGuias(String? empresaId) {
    _guias?.cancel();
    _guias = ref
        .read(repositorioGuiasProvider)
        .observarGuias(empresaId: empresaId, historicas: historicas)
        .listen((guias) => state = state.copyWith(guias: guias));
  }

  void _alCambiarEmpresas(List<Empresa> empresas) {
    state = state.copyWith(empresas: empresas);
    final seleccionada = state.empresaSeleccionada;
    // Si el chofer dejó de trabajar para la empresa, vuelve a "todas".
    if (seleccionada != null && !empresas.any((e) => e.id == seleccionada)) {
      seleccionarEmpresa(null);
    }
  }
}

/// Texto para el usuario según el tipo de error.
String mensajeError(ErrorSincronizacion error) => switch (error.tipo) {
  TipoErrorSincronizacion.sinConexion =>
    'Sin conexión. No se pudieron actualizar las guías.',
  TipoErrorSincronizacion.servidor =>
    'El servidor no está disponible. Intente más tarde.',
  TipoErrorSincronizacion.desconocido =>
    'No se pudieron actualizar las guías. Intente de nuevo.',
};
