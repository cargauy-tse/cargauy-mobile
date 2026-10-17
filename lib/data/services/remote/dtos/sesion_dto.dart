import 'package:json_annotation/json_annotation.dart';

part 'sesion_dto.g.dart';

/// Respuesta de `POST /auth/gubuy/canje` y `GET /auth/me`.
/// `/auth/me` no incluye [token] ni [tipo].
@JsonSerializable(createToJson: false)
class SesionDto {
  const SesionDto({
    this.token,
    this.tipo,
    required this.expiraEn,
    required this.rol,
    required this.ci,
    required this.nombre,
    required this.apellido,
  });

  factory SesionDto.fromJson(Map<String, dynamic> json) =>
      _$SesionDtoFromJson(json);

  final String? token;
  final String? tipo;
  final DateTime expiraEn;
  final String rol;
  final String ci;
  final String nombre;
  final String apellido;

  // No incluye el token para que nunca termine en un log.
  @override
  String toString() => 'SesionDto(rol: $rol, expiraEn: $expiraEn)';
}
