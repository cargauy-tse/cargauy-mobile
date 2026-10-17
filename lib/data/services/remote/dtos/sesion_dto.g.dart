// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sesion_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SesionDto _$SesionDtoFromJson(Map<String, dynamic> json) => SesionDto(
  token: json['token'] as String?,
  tipo: json['tipo'] as String?,
  expiraEn: DateTime.parse(json['expiraEn'] as String),
  rol: json['rol'] as String,
  ci: json['ci'] as String,
  nombre: json['nombre'] as String,
  apellido: json['apellido'] as String,
);
