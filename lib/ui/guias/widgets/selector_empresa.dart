import 'package:material_ui/material_ui.dart';

import '../../../domain/models/empresa.dart';
import '../../core/themes/dimens.dart';

/// Campo para elegir de qué empresa ver las guías; `null` es "todas". Abre
/// una hoja inferior con las empresas y cuántas guías tiene cada una.
class SelectorEmpresa extends StatelessWidget {
  const SelectorEmpresa({
    super.key,
    required this.empresas,
    required this.seleccionada,
    required this.cantidadPorEmpresa,
    required this.cantidadTotal,
    required this.alSeleccionar,
  });

  final List<Empresa> empresas;
  final String? seleccionada;
  final Map<String, int> cantidadPorEmpresa;
  final int cantidadTotal;
  final ValueChanged<String?> alSeleccionar;

  Future<void> _abrir(BuildContext context) async {
    final eleccion = await showModalBottomSheet<({String? empresaId})>(
      context: context,
      // Encima de la barra de navegación, no dentro de la pestaña.
      useRootNavigator: true,
      showDragHandle: true,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _HojaEmpresas(
        empresas: empresas,
        seleccionada: seleccionada,
        cantidadPorEmpresa: cantidadPorEmpresa,
        cantidadTotal: cantidadTotal,
      ),
    );
    // `null` si se cerró sin elegir.
    if (eleccion != null) alSeleccionar(eleccion.empresaId);
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    // Puede llegar una selección que ya no está mientras el ViewModel la
    // descarta.
    final nombre =
        empresas.where((e) => e.id == seleccionada).firstOrNull?.nombre ??
        _todas;

    return InkWell(
      onTap: () => _abrir(context),
      borderRadius: BorderRadius.circular(Dimens.radius),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: 'Empresa',
          floatingLabelBehavior: FloatingLabelBehavior.always,
          prefixIcon: Icon(
            Icons.apartment_outlined,
            color: tema.colorScheme.primary,
          ),
          suffixIcon: const Icon(Icons.keyboard_arrow_down),
        ),
        child: Text(
          nombre,
          overflow: TextOverflow.ellipsis,
          style: tema.textTheme.bodyLarge?.copyWith(
            color: tema.colorScheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

const _todas = 'Todas las empresas';

String _textoCantidad(int n) => n == 1 ? '1 guía' : '$n guías';

class _HojaEmpresas extends StatelessWidget {
  const _HojaEmpresas({
    required this.empresas,
    required this.seleccionada,
    required this.cantidadPorEmpresa,
    required this.cantidadTotal,
  });

  final List<Empresa> empresas;
  final String? seleccionada;
  final Map<String, int> cantidadPorEmpresa;
  final int cantidadTotal;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final seleccionValida = empresas.any((e) => e.id == seleccionada)
        ? seleccionada
        : null;
    final opciones = [
      _OpcionEmpresa(
        nombre: _todas,
        cantidad: cantidadTotal,
        seleccionada: seleccionValida == null,
        alTocar: () => Navigator.pop(context, (empresaId: null)),
      ),
      for (final empresa in empresas)
        _OpcionEmpresa(
          nombre: empresa.nombre,
          cantidad: cantidadPorEmpresa[empresa.id] ?? 0,
          seleccionada: empresa.id == seleccionValida,
          alTocar: () => Navigator.pop(context, (empresaId: empresa.id)),
        ),
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Dimens.paddingM),
          child: Text(
            'Filtrar por empresa',
            style: tema.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Flexible(
          child: ListView.separated(
            shrinkWrap: true,
            // Más aire abajo, además del área del indicador de inicio.
            padding: EdgeInsets.fromLTRB(
              Dimens.paddingM,
              Dimens.paddingM,
              Dimens.paddingM,
              Dimens.paddingL + MediaQuery.viewPaddingOf(context).bottom,
            ),
            itemCount: opciones.length,
            separatorBuilder: (_, _) => const SizedBox(height: Dimens.paddingS),
            itemBuilder: (_, i) => opciones[i],
          ),
        ),
      ],
    );
  }
}

class _OpcionEmpresa extends StatelessWidget {
  const _OpcionEmpresa({
    required this.nombre,
    required this.cantidad,
    required this.seleccionada,
    required this.alTocar,
  });

  final String nombre;
  final int cantidad;
  final bool seleccionada;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final colores = tema.colorScheme;
    final isLight = tema.brightness == Brightness.light;

    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: seleccionada,
      child: Material(
        color: seleccionada
            ? colores.primary.withValues(alpha: isLight ? 0.08 : 0.2)
            : colores.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Dimens.radius),
          side: BorderSide(
            color: seleccionada ? colores.primary : colores.outlineVariant,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: alTocar,
          child: Padding(
            padding: const EdgeInsets.all(Dimens.paddingM),
            child: Row(
              children: [
                Icon(
                  seleccionada
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  color: seleccionada ? colores.primary : colores.outline,
                ),
                const SizedBox(width: Dimens.paddingM),
                Expanded(
                  child: Text(
                    nombre,
                    overflow: TextOverflow.ellipsis,
                    style: tema.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: Dimens.paddingS),
                Text(
                  _textoCantidad(cantidad),
                  style: tema.textTheme.bodyMedium?.copyWith(
                    color: colores.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
