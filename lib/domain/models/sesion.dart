import 'package:freezed_annotation/freezed_annotation.dart';

part 'sesion.freezed.dart';

/// Datos del usuario autenticado. El token no forma parte del modelo: queda
/// dentro de la capa de datos.
@freezed
abstract class Sesion with _$Sesion {
  const factory Sesion({
    required DateTime expiraEn,
    required String rol,
    required String ci,
    required String nombre,
    required String apellido,
  }) = _Sesion;
}
