import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums_guia.dart';

part 'empresa.freezed.dart';

/// Empresa para la que trabaja el chofer.
@freezed
abstract class Empresa with _$Empresa {
  const factory Empresa({
    required String id,
    required String nombre,
    required String numero,
    required Rubro rubro,
  }) = _Empresa;
}
