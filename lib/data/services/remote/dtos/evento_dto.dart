import 'package:json_annotation/json_annotation.dart';

import 'guia_dto.dart';

part 'evento_dto.g.dart';

/// Evento del viaje (`DetalleEventoViajeDto`), como lo devuelven
/// `POST /guias/{id}/eventos` y `GET /guias/{id}/eventos`.
@JsonSerializable(createToJson: false)
class EventoDto {
  const EventoDto({
    required this.id,
    required this.guiaId,
    required this.tipo,
    required this.timestamp,
    this.peso,
    this.descripcion,
    this.archivos,
    this.autogenerado,
    this.ubicacion,
  });

  factory EventoDto.fromJson(Map<String, dynamic> json) =>
      _$EventoDtoFromJson(json);

  final String id;
  final String guiaId;
  final String tipo;
  final DateTime timestamp;
  final double? peso;
  final String? descripcion;

  /// Solo en incidentes. Las URLs vencen: no se guardan.
  final List<ArchivoEventoDto>? archivos;
  final bool? autogenerado;

  /// `null` si el dispositivo no la informó.
  final CoordenadaDto? ubicacion;
}

@JsonSerializable(createToJson: false)
class ArchivoEventoDto {
  const ArchivoEventoDto({required this.nombre, required this.url});

  factory ArchivoEventoDto.fromJson(Map<String, dynamic> json) =>
      _$ArchivoEventoDtoFromJson(json);

  final String nombre;
  final String url;
}
