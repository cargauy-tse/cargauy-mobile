import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/enums_evento.dart';
import '../../../domain/models/guia.dart';
import '../../../utils/formato_peso.dart';
import '../../core/themes/dimens.dart';
import '../../core/widgets/borde_punteado.dart';
import '../view_models/registrar_evento_view_model.dart';
import 'numero_guia.dart';
import 'tarjeta_eventos.dart';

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
const _tipos = [TipoEvento.carga, TipoEvento.descarga, TipoEvento.incidente];

class HojaRegistrarEvento extends ConsumerStatefulWidget {
  const HojaRegistrarEvento({super.key, required this.guia});

  final Guia guia;

  @override
  ConsumerState<HojaRegistrarEvento> createState() =>
      _HojaRegistrarEventoState();
}

class _HojaRegistrarEventoState extends ConsumerState<HojaRegistrarEvento> {
  final _formulario = GlobalKey<FormState>();
  final _peso = TextEditingController();
  final _descripcion = TextEditingController();

  /// Más corto que el máximo del backend (5000 caracteres).
  static const _maxDescripcion = 500;

  @override
  void dispose() {
    _peso.dispose();
    _descripcion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = registrarEventoViewModelProvider(widget.guia.id);
    final state = ref.watch(provider);
    final viewModel = ref.read(provider.notifier);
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
      child: Form(
        key: _formulario,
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
            DropdownMenu<TipoEvento>(
              initialSelection: state.tipo,
              // Solo elegir: sin escribir para buscar ni filtrar.
              selectOnly: true,
              expandedInsets: EdgeInsets.zero,
              trailingIcon: const Icon(Icons.keyboard_arrow_down),
              selectedTrailingIcon: const Icon(Icons.keyboard_arrow_up),
              dropdownMenuEntries: [
                for (final tipo in _tipos)
                  DropdownMenuEntry(value: tipo, label: nombreTipoEvento(tipo)),
              ],
              onSelected: (tipo) {
                if (tipo == null || tipo == state.tipo) return;
                // Un peso de carga no sirve para una descarga.
                _peso.clear();
                viewModel.cambiarTipo(tipo);
              },
            ),
            const SizedBox(height: Dimens.paddingL),
            ...switch (state.tipo) {
              TipoEvento.descarga => _campoPeso(etiqueta, 'descargado'),
              TipoEvento.incidente => [
                Text('Descripción del incidente', style: etiqueta),
                const SizedBox(height: Dimens.paddingS),
                TextFormField(
                  controller: _descripcion,
                  minLines: 4,
                  maxLines: 8,
                  maxLength: _maxDescripcion,
                  textCapitalization: TextCapitalization.sentences,
                  validator: (texto) => (texto ?? '').trim().isEmpty
                      ? 'Describa qué pasó.'
                      : null,
                ),
                const SizedBox(height: Dimens.paddingM),
                Row(
                  children: [
                    Expanded(child: Text('Fotos', style: etiqueta)),
                    Text(
                      'Opcional',
                      style: tema.textTheme.bodyMedium?.copyWith(
                        color: tema.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                _Fotos(
                  fotos: state.fotos,
                  puedeAgregar: state.puedeAgregarFotos,
                  alAgregar: viewModel.agregarFotos,
                  alQuitar: viewModel.quitarFoto,
                ),
              ],
              _ => _campoPeso(etiqueta, 'cargado'),
            },
            const SizedBox(height: Dimens.paddingL),
            FilledButton(
              onPressed: state.guardando ? null : () => _registrar(viewModel),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(Dimens.alturaBoton),
              ),
              // Puede tardar unos segundos en obtener la ubicación.
              child: state.guardando
                  ? const SizedBox.square(
                      dimension: Dimens.paddingM,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Registrar'),
            ),
            const SizedBox(height: Dimens.paddingS),
            OutlinedButton(
              onPressed: state.guardando
                  ? null
                  : () => Navigator.of(context).pop(),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(Dimens.alturaBoton),
              ),
              child: const Text('Cancelar'),
            ),
          ],
        ),
      ),
    );
  }

  /// [participio]: `cargado` o `descargado`.
  List<Widget> _campoPeso(TextStyle? etiqueta, String participio) => [
    Text('Kilogramos ${participio}s', style: etiqueta),
    const SizedBox(height: Dimens.paddingS),
    TextFormField(
      controller: _peso,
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
      ),
      validator: (texto) => (parsearPeso(texto ?? '') ?? 0) <= 0
          ? 'Ingrese un peso mayor a 0.'
          : null,
    ),
    // Fuera del `InputDecoration`: el `helperText` queda sangrado con el
    // padding interno del campo en vez de alinearse con el borde.
    const SizedBox(height: Dimens.paddingS),
    Text(
      'Peso total $participio en este punto.',
      style: Theme.of(context).textTheme.bodySmall
          ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
    ),
  ];

  Future<void> _registrar(RegistrarEventoViewModel viewModel) async {
    if (!_formulario.currentState!.validate()) return;
    final mensajes = ScaffoldMessenger.of(context);
    final navegador = Navigator.of(context);
    final registrado = await viewModel.registrar(
      peso: parsearPeso(_peso.text),
      descripcion: _descripcion.text.trim(),
    );
    if (registrado) navegador.pop();
    mensajes.showSnackBar(
      SnackBar(
        content: Text(
          registrado
              ? 'Evento registrado'
              : 'No se pudo guardar el evento. Intente de nuevo.',
        ),
      ),
    );
  }
}

/// Miniaturas de las fotos elegidas, de a 3 por fila, y el botón para
/// agregar más de la galería.
class _Fotos extends StatelessWidget {
  const _Fotos({
    required this.fotos,
    required this.puedeAgregar,
    required this.alAgregar,
    required this.alQuitar,
  });

  final List<String> fotos;
  final bool puedeAgregar;
  final VoidCallback alAgregar;
  final ValueChanged<int> alQuitar;

  static const _porFila = 3;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, restricciones) {
        final lado =
            (restricciones.maxWidth - Dimens.paddingM * (_porFila - 1)) /
            _porFila;
        return Padding(
          // Lugar para el botón de quitar, que sobresale de la miniatura.
          padding: const EdgeInsets.only(top: Dimens.paddingM),
          child: Wrap(
            spacing: Dimens.paddingM,
            runSpacing: Dimens.paddingM,
            children: [
              for (final (i, foto) in fotos.indexed)
                _Miniatura(
                  ruta: foto,
                  lado: lado,
                  numero: i + 1,
                  alQuitar: () => alQuitar(i),
                ),
              if (puedeAgregar) _BotonGaleria(lado: lado, alTocar: alAgregar),
            ],
          ),
        );
      },
    );
  }
}

class _Miniatura extends StatelessWidget {
  const _Miniatura({
    required this.ruta,
    required this.lado,
    required this.numero,
    required this.alQuitar,
  });

  final String ruta;
  final double lado;
  final int numero;
  final VoidCallback alQuitar;

  static const _boton = 28.0;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    final pixeles = (lado * MediaQuery.devicePixelRatioOf(context)).round();
    return SizedBox.square(
      dimension: lado,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(Dimens.radius),
              child: Image.file(
                File(ruta),
                fit: BoxFit.cover,
                cacheWidth: pixeles,
                semanticLabel: 'Foto $numero',
                errorBuilder: (_, _, _) => ColoredBox(
                  color: colores.surfaceContainerHighest,
                  child: Icon(
                    Icons.image_outlined,
                    color: colores.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: -_boton / 2 + Dimens.paddingXs,
            right: -_boton / 2 + Dimens.paddingXs,
            child: Material(
              color: colores.inverseSurface,
              shape: CircleBorder(
                side: BorderSide(color: colores.surface, width: 2),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: alQuitar,
                child: Tooltip(
                  message: 'Quitar foto $numero',
                  child: SizedBox.square(
                    dimension: _boton,
                    child: Icon(
                      Icons.close,
                      size: 16,
                      color: colores.onInverseSurface,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BotonGaleria extends StatelessWidget {
  const _BotonGaleria({required this.lado, required this.alTocar});

  final double lado;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    final forma = BorderRadius.circular(Dimens.radius);
    return SizedBox.square(
      dimension: lado,
      child: BordePunteado(
        color: colores.outline,
        child: Material(
          color: colores.surfaceContainerLow,
          borderRadius: forma,
          child: Tooltip(
            message: 'Agregar fotos',
            child: InkWell(
              onTap: alTocar,
              borderRadius: forma,
              child: Center(
                child: Icon(
                  Icons.add,
                  color: colores.primary,
                  size: 32,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
