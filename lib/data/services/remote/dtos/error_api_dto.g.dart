// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_api_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ErrorApiDto _$ErrorApiDtoFromJson(Map<String, dynamic> json) => ErrorApiDto(
  estado: (json['estado'] as num).toInt(),
  codigo: json['codigo'] as String,
  mensaje: json['mensaje'] as String?,
  detalles: json['detalles'] as List<dynamic>?,
);
