// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guia_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GuiaDto _$GuiaDtoFromJson(Map<String, dynamic> json) => GuiaDto(
  id: json['id'] as String,
  empresaId: json['empresaId'] as String,
  rubroCliente: json['rubroCliente'] as String,
  tipoCarga: json['tipoCarga'] as String,
  pesoCarga: (json['pesoCarga'] as num).toDouble(),
  fecha: json['fecha'] as String,
  origen: json['origen'] as String,
  destino: json['destino'] as String,
  ubicacionOrigen: CoordenadaDto.fromJson(
    json['ubicacionOrigen'] as Map<String, dynamic>,
  ),
  ubicacionDestino: CoordenadaDto.fromJson(
    json['ubicacionDestino'] as Map<String, dynamic>,
  ),
  estado: json['estado'] as String,
  vehiculoId: json['vehiculoId'] as String?,
  choferId: json['choferId'] as String?,
  creado: DateTime.parse(json['creado'] as String),
);

CoordenadaDto _$CoordenadaDtoFromJson(Map<String, dynamic> json) =>
    CoordenadaDto(
      latitud: (json['latitud'] as num).toDouble(),
      longitud: (json['longitud'] as num).toDouble(),
    );
