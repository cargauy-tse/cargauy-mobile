import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'elegir_fotos.g.dart';

@riverpod
ElegirFotos elegirFotos(Ref ref) => ElegirFotos();

/// Elige fotos de la galería, ya achicadas y comprimidas para que un
/// incidente con 5 quede bien por debajo del límite de 10 MB del backend.
class ElegirFotos {
  ElegirFotos([ImagePicker? picker]) : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  static const _ladoMaximo = 1600.0;
  static const _calidad = 80;

  /// Rutas temporales de hasta [maximo] fotos; vacío si se cancela o no hay
  /// acceso a la galería.
  Future<List<String>> call({required int maximo}) async {
    if (maximo < 1) return const [];
    try {
      // `pickMultiImage` exige un límite de al menos 2.
      if (maximo == 1) {
        final foto = await _picker.pickImage(
          source: ImageSource.gallery,
          maxWidth: _ladoMaximo,
          maxHeight: _ladoMaximo,
          imageQuality: _calidad,
        );
        return [?foto?.path];
      }
      final fotos = await _picker.pickMultiImage(
        limit: maximo,
        maxWidth: _ladoMaximo,
        maxHeight: _ladoMaximo,
        imageQuality: _calidad,
      );
      // En Android el límite es solo una sugerencia.
      return [for (final f in fotos.take(maximo)) f.path];
    } on PlatformException {
      return const [];
    }
  }
}
