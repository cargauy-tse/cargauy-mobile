import 'package:json_annotation/json_annotation.dart';

part 'sesion_guardada.g.dart';

/// Sesión persistida en el almacenamiento seguro del sistema.
@JsonSerializable()
class SesionGuardada {
  const SesionGuardada({
    required this.token,
    required this.expiraEn,
    required this.rol,
    required this.ci,
    required this.nombre,
    required this.apellido,
  });

  factory SesionGuardada.fromJson(Map<String, dynamic> json) =>
      _$SesionGuardadaFromJson(json);

  Map<String, dynamic> toJson() => _$SesionGuardadaToJson(this);

  final String token;
  final DateTime expiraEn;
  final String rol;
  final String ci;
  final String nombre;
  final String apellido;

  // No incluye el token para que nunca termine en un log.
  @override
  String toString() => 'SesionGuardada(rol: $rol, expiraEn: $expiraEn)';
}
