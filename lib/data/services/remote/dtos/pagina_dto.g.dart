// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pagina_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginaDto<T> _$PaginaDtoFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => PaginaDto<T>(
  contenido: (json['contenido'] as List<dynamic>).map(fromJsonT).toList(),
  page: (json['page'] as num).toInt(),
  size: (json['size'] as num).toInt(),
  totalElementos: (json['totalElementos'] as num).toInt(),
  totalPaginas: (json['totalPaginas'] as num).toInt(),
);
