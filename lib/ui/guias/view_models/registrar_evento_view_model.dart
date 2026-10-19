import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/repositories/repositorio_eventos.dart';
import '../../../domain/models/enums_evento.dart';
import '../../../domain/use_cases/elegir_fotos.dart';
import '../../../utils/result.dart';

part 'registrar_evento_view_model.freezed.dart';
part 'registrar_evento_view_model.g.dart';

@freezed
abstract class RegistrarEventoState with _$RegistrarEventoState {
  const factory RegistrarEventoState({
    @Default(TipoEvento.carga) TipoEvento tipo,

    /// Rutas temporales de las fotos elegidas; solo se usan en incidentes.
    @Default([]) List<String> fotos,
    @Default(false) bool guardando,
  }) = _RegistrarEventoState;

  const RegistrarEventoState._();

  /// El backend acepta hasta 5 por incidente.
  static const maxFotos = 5;

  bool get puedeAgregarFotos => fotos.length < maxFotos;
}

/// Formulario de la hoja para registrar un evento durante el viaje (carga,
/// descarga o incidente). Los campos de texto quedan en el widget.
@riverpod
class RegistrarEventoViewModel extends _$RegistrarEventoViewModel {
  @override
  RegistrarEventoState build(String guiaId) => const RegistrarEventoState();

  void cambiarTipo(TipoEvento tipo) => state = state.copyWith(tipo: tipo);

  Future<void> agregarFotos() async {
    final nuevas = await ref.read(elegirFotosProvider)(
      maximo: RegistrarEventoState.maxFotos - state.fotos.length,
    );
    if (!ref.mounted || nuevas.isEmpty) return;
    state = state.copyWith(
      fotos: [
        ...state.fotos,
        ...nuevas,
      ].take(RegistrarEventoState.maxFotos).toList(),
    );
  }

  void quitarFoto(int indice) =>
      state = state.copyWith(fotos: [...state.fotos]..removeAt(indice));

  /// Guarda el evento para enviarlo; `false` si no se pudo guardar.
  /// [peso] y [descripcion] ya vienen validados por el formulario.
  Future<bool> registrar({double? peso, String? descripcion}) async {
    if (state.guardando) return false;
    state = state.copyWith(guardando: true);
    final tipo = state.tipo;
    final resultado = await ref
        .read(repositorioEventosProvider)
        .registrar(
          guiaId: guiaId,
          tipo: tipo,
          peso: tipo == TipoEvento.carga || tipo == TipoEvento.descarga
              ? peso
              : null,
          descripcion: tipo == TipoEvento.incidente ? descripcion : null,
          fotos: tipo == TipoEvento.incidente ? state.fotos : const [],
        );
    if (ref.mounted) state = state.copyWith(guardando: false);
    return resultado is Ok;
  }
}
