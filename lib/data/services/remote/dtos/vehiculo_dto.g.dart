// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehiculo_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VehiculoDto _$VehiculoDtoFromJson(Map<String, dynamic> json) => VehiculoDto(
  id: json['id'] as String,
  matricula: json['matricula'] as String,
  marca: json['marca'] as String,
  modelo: json['modelo'] as String,
  peso: (json['peso'] as num).toDouble(),
  capacidad: (json['capacidad'] as num).toDouble(),
  empresaId: json['empresaId'] as String,
);
