import 'package:json_annotation/json_annotation.dart';

part 'vehiculo_dto.g.dart';

/// Cuerpo de `GET /vehiculos/{id}`. La ITV y el PNC no se usan en la app.
@JsonSerializable(createToJson: false)
class VehiculoDto {
  const VehiculoDto({
    required this.id,
    required this.matricula,
    required this.marca,
    required this.modelo,
    required this.peso,
    required this.capacidad,
    required this.empresaId,
  });

  factory VehiculoDto.fromJson(Map<String, dynamic> json) =>
      _$VehiculoDtoFromJson(json);

  final String id;
  final String matricula;
  final String marca;
  final String modelo;

  /// En kg.
  final double peso;

  /// Carga máxima, en kg.
  final double capacidad;
  final String empresaId;
}
