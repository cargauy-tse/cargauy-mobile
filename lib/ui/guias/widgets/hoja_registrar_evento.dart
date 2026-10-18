import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/guia.dart';
import '../../core/themes/dimens.dart';
import 'numero_guia.dart';

/// Hoja inferior para registrar un evento del viaje de [guia].
Future<void> mostrarHojaRegistrarEvento(BuildContext context, Guia guia) =>
    showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      showDragHandle: true,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => HojaRegistrarEvento(guia: guia),
    );

/// Eventos que el chofer registra desde esta hoja; el inicio y el fin tienen
/// su propio botón.
enum _TipoEvento { carga, descarga, incidente }

// TODO(eventos): guardar el evento en la base local y sincronizarlo.
class HojaRegistrarEvento extends StatefulWidget {
  const HojaRegistrarEvento({super.key, required this.guia});

  final Guia guia;

  @override
  State<HojaRegistrarEvento> createState() => _HojaRegistrarEventoState();
}

class _HojaRegistrarEventoState extends State<HojaRegistrarEvento> {
  var _tipo = _TipoEvento.carga;

  /// El backend acepta hasta 5000 caracteres.
  static const _maxDescripcion = 5000;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final etiqueta = tema.textTheme.titleSmall?.copyWith(
      fontWeight: FontWeight.w600,
    );

    return SingleChildScrollView(
      // Por encima del teclado y del indicador de inicio.
      padding: EdgeInsets.fromLTRB(
        Dimens.paddingL,
        0,
        Dimens.paddingL,
        Dimens.paddingL +
            MediaQuery.viewInsetsOf(context).bottom +
            MediaQuery.viewPaddingOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Registrar evento',
            style: tema.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            'Guía ${numeroGuia(widget.guia.id)}',
            style: tema.textTheme.bodyMedium?.copyWith(
              color: tema.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: Dimens.paddingL),
          Text('Tipo de evento', style: etiqueta),
          const SizedBox(height: Dimens.paddingS),
          DropdownMenu<_TipoEvento>(
            initialSelection: _tipo,
            // Solo elegir: sin escribir para buscar ni filtrar.
            selectOnly: true,
            expandedInsets: EdgeInsets.zero,
            trailingIcon: const Icon(Icons.keyboard_arrow_down),
            selectedTrailingIcon: const Icon(Icons.keyboard_arrow_up),
            dropdownMenuEntries: [
              for (final tipo in _TipoEvento.values)
                DropdownMenuEntry(value: tipo, label: _nombre(tipo)),
            ],
            onSelected: (tipo) => setState(() => _tipo = tipo ?? _tipo),
          ),
          const SizedBox(height: Dimens.paddingL),
          ...switch (_tipo) {
            _TipoEvento.carga => _campoPeso(etiqueta, 'cargado'),
            _TipoEvento.descarga => _campoPeso(etiqueta, 'descargado'),
            _TipoEvento.incidente => [
              Text('Descripción del incidente', style: etiqueta),
              const SizedBox(height: Dimens.paddingS),
              const TextField(
                key: ValueKey(_TipoEvento.incidente),
                minLines: 4,
                maxLines: 8,
                maxLength: _maxDescripcion,
                textCapitalization: TextCapitalization.sentences,
                // El límite solo evita un rechazo del backend: sin contador.
                decoration: InputDecoration(counterText: ''),
              ),
            ],
          },
          const SizedBox(height: Dimens.paddingL),
          FilledButton(
            onPressed: () {},
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(Dimens.alturaBoton),
            ),
            child: const Text('Registrar'),
          ),
        ],
      ),
    );
  }

  /// [participio]: `cargado` o `descargado`.
  List<Widget> _campoPeso(TextStyle? etiqueta, String participio) => [
    Text('Kilogramos ${participio}s', style: etiqueta),
    const SizedBox(height: Dimens.paddingS),
    TextField(
      // Uno por tipo: al cambiar de carga a descarga se vacía.
      key: ValueKey(_tipo),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        // Hasta 3 decimales, con coma o punto.
        FilteringTextInputFormatter.allow(RegExp(r'^\d*([.,]\d{0,3})?')),
      ],
      decoration: InputDecoration(
        // `suffixText` se oculta con el campo vacío y sin foco.
        suffixIcon: const Padding(
          padding: EdgeInsets.symmetric(horizontal: Dimens.paddingM),
          child: Text('kg'),
        ),
        suffixIconConstraints: const BoxConstraints(),
        helperText: 'Peso total $participio en este punto.',
      ),
    ),
  ];
}

String _nombre(_TipoEvento tipo) => switch (tipo) {
  _TipoEvento.carga => 'Carga',
  _TipoEvento.descarga => 'Descarga',
  _TipoEvento.incidente => 'Incidente',
};
