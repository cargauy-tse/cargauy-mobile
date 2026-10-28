import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../data/repositories/repositorio_guias.dart';
import '../../../domain/models/enums_guia.dart';
import '../../../domain/models/error_sincronizacion.dart';
import '../../../routing/routes.dart';
import '../../../utils/formato_fecha.dart';
import '../../core/themes/dimens.dart';
import '../../core/widgets/error_view.dart';
import '../../core/widgets/loading_view.dart';
import '../../core/widgets/titulo_seccion.dart';
import '../view_models/guias_view_model.dart';
import 'selector_empresa.dart';
import 'tarjeta_guia.dart';

/// Guías vigentes asignadas al chofer o, si [historicas], las finalizadas y
/// no realizadas.
class PantallaGuias extends ConsumerWidget {
  const PantallaGuias({super.key, this.historicas = false});

  final bool historicas;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = guiasViewModelProvider(historicas: historicas);
    final state = ref.watch(provider);
    final viewModel = ref.read(provider.notifier);
    final guias = state.guias;
    final nuncaSincronizado = state.ultimaSincronizacion == null;

    final Widget cuerpo;
    if (guias == null ||
        (guias.isEmpty && nuncaSincronizado && state.refrescando)) {
      cuerpo = const LoadingView();
    } else if (guias.isEmpty && nuncaSincronizado && state.error != null) {
      cuerpo = ErrorView(
        message: mensajeError(state.error!),
        onRetry: viewModel.refrescar,
      );
    } else {
      final ahora = DateTime.now();
      cuerpo = RefreshIndicator(
        onRefresh: viewModel.refrescar,
        child: CustomScrollView(
          // Para poder refrescar aunque la lista no llene la pantalla.
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            if (state.error case final error?)
              SliverToBoxAdapter(
                child: _AvisoDesactualizado(
                  error: error,
                  ultimaSincronizacion: state.ultimaSincronizacion,
                  ahora: ahora,
                ),
              ),
            if (guias.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: _SinGuias(
                  historicas: historicas,
                  filtrando: state.empresaSeleccionada != null,
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.all(Dimens.paddingM),
                sliver: SliverList.list(
                  children: [
                    for (final (indice, seccion)
                        in state.secciones.indexed) ...[
                      if (indice > 0) const SizedBox(height: Dimens.paddingL),
                      TituloSeccion(_tituloSeccion(seccion.estado)),
                      for (final (i, guia) in seccion.guias.indexed) ...[
                        if (i > 0) const SizedBox(height: Dimens.paddingM),
                        TarjetaGuia(
                          guia,
                          ahora: ahora,
                          ruta: historicas
                              ? Routes.detalleHistorial(guia.id)
                              : Routes.detalleGuia(guia.id),
                        ),
                      ],
                    ],
                  ],
                ),
              ),
          ],
        ),
      );
    }

    final colores = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(historicas ? 'Historial' : 'Guías'),
        scrolledUnderElevation: 0,
      ),
      body: Column(
        children: [
          ColoredBox(
            color: colores.surface,
            child: Padding(
              padding: const EdgeInsets.all(Dimens.paddingM),
              child: SelectorEmpresa(
                empresas: state.empresas,
                seleccionada: state.empresaSeleccionada,
                cantidadPorEmpresa: state.cantidadPorEmpresa,
                cantidadTotal: state.cantidadTotal,
                alSeleccionar: viewModel.seleccionarEmpresa,
              ),
            ),
          ),
          const Divider(height: 1),
          Expanded(child: cuerpo),
        ],
      ),
    );
  }
}

String _tituloSeccion(EstadoGuia estado) => switch (estado) {
  EstadoGuia.enCurso => 'En curso',
  EstadoGuia.pendiente => 'Pendientes',
  EstadoGuia.incompleta => 'Incompletas',
  EstadoGuia.noRealizada => 'No realizadas',
  EstadoGuia.finalizada => 'Finalizadas',
};

/// Avisa que se muestran los datos guardados porque falló el refresco.
class _AvisoDesactualizado extends StatelessWidget {
  const _AvisoDesactualizado({
    required this.error,
    required this.ultimaSincronizacion,
    required this.ahora,
  });

  final ErrorSincronizacion error;
  final DateTime? ultimaSincronizacion;
  final DateTime ahora;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final color = tema.colorScheme.onSurfaceVariant;
    final motivo = error.tipo == TipoErrorSincronizacion.sinConexion
        ? 'Sin conexión'
        : 'No se pudo actualizar';
    final ultima = ultimaSincronizacion;
    final texto = ultima == null
        ? motivo
        : '$motivo · actualizado ${formatearHace(ultima, ahora)}';

    return ColoredBox(
      color: tema.colorScheme.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: Dimens.paddingM,
          vertical: Dimens.paddingS,
        ),
        child: Row(
          children: [
            Icon(Icons.cloud_off_outlined, size: Dimens.paddingM, color: color),
            const SizedBox(width: Dimens.paddingS),
            Expanded(
              child: Text(
                texto,
                style: tema.textTheme.bodySmall?.copyWith(color: color),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SinGuias extends StatelessWidget {
  const _SinGuias({required this.historicas, required this.filtrando});

  final bool historicas;
  final bool filtrando;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final color = tema.colorScheme.onSurfaceVariant;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Dimens.paddingL),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              historicas ? Icons.history : Icons.local_shipping_outlined,
              size: 48,
              color: color,
            ),
            const SizedBox(height: Dimens.paddingS),
            Text(
              switch ((historicas, filtrando)) {
                (false, false) => 'No tiene guías asignadas',
                (false, true) => 'No tiene guías de esta empresa',
                (true, false) =>
                  'No tiene guías finalizadas en los últimos '
                      '${RepositorioGuias.diasHistorial} días',
                (true, true) =>
                  'No tiene guías finalizadas de esta empresa en los '
                      'últimos ${RepositorioGuias.diasHistorial} días',
              },
              textAlign: TextAlign.center,
              style: tema.textTheme.bodyLarge?.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}
