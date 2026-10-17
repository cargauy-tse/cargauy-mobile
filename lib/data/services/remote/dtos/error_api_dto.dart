import 'package:json_annotation/json_annotation.dart';

part 'error_api_dto.g.dart';

/// Formato común de los errores del backend. La app elige el texto a mostrar
/// a partir de [codigo]; [mensaje] es para desarrolladores.
@JsonSerializable(createToJson: false)
class ErrorApiDto {
  const ErrorApiDto({
    required this.estado,
    required this.codigo,
    this.mensaje,
    this.detalles,
  });

  factory ErrorApiDto.fromJson(Map<String, dynamic> json) =>
      _$ErrorApiDtoFromJson(json);

  final int estado;
  final String codigo;
  final String? mensaje;
  final List<dynamic>? detalles;
}
