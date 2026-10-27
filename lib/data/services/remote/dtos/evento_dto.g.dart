// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'evento_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EventoDto _$EventoDtoFromJson(Map<String, dynamic> json) => EventoDto(
  id: json['id'] as String,
  guiaId: json['guiaId'] as String,
  tipo: json['tipo'] as String,
  timestamp: DateTime.parse(json['timestamp'] as String),
  peso: (json['peso'] as num?)?.toDouble(),
  descripcion: json['descripcion'] as String?,
  archivos: (json['archivos'] as List<dynamic>?)
      ?.map((e) => ArchivoEventoDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  autogenerado: json['autogenerado'] as bool?,
  ubicacion: json['ubicacion'] == null
      ? null
      : CoordenadaDto.fromJson(json['ubicacion'] as Map<String, dynamic>),
);

ArchivoEventoDto _$ArchivoEventoDtoFromJson(Map<String, dynamic> json) =>
    ArchivoEventoDto(
      nombre: json['nombre'] as String,
      url: json['url'] as String,
    );
