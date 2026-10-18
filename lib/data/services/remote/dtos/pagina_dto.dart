import 'package:json_annotation/json_annotation.dart';

part 'pagina_dto.g.dart';

/// Envoltorio de las respuestas paginadas. [page] empieza en 1.
@JsonSerializable(createToJson: false, genericArgumentFactories: true)
class PaginaDto<T> {
  const PaginaDto({
    required this.contenido,
    required this.page,
    required this.size,
    required this.totalElementos,
    required this.totalPaginas,
  });

  factory PaginaDto.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$PaginaDtoFromJson(json, fromJsonT);

  final List<T> contenido;
  final int page;
  final int size;
  final int totalElementos;
  final int totalPaginas;
}
