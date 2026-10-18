import 'package:json_annotation/json_annotation.dart';

part 'empresa_dto.g.dart';

/// Ítem de `GET /empresas/mias`.
@JsonSerializable(createToJson: false)
class EmpresaDto {
  const EmpresaDto({
    required this.id,
    required this.nombre,
    required this.numero,
    required this.rubro,
  });

  factory EmpresaDto.fromJson(Map<String, dynamic> json) =>
      _$EmpresaDtoFromJson(json);

  final String id;
  final String nombre;
  final String numero;
  final String rubro;
}
