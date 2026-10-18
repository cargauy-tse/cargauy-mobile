import 'package:json_annotation/json_annotation.dart';

part 'guia_dto.g.dart';

/// Ítem de `GET /guias/mias` (el mismo cuerpo que `GET /guias/{id}`). Los
/// enums llegan como texto y se validan al pasarlos a la base local.
@JsonSerializable(createToJson: false)
class GuiaDto {
  const GuiaDto({
    required this.id,
    required this.empresaId,
    required this.rubroCliente,
    required this.tipoCarga,
    required this.pesoCarga,
    required this.fecha,
    required this.origen,
    required this.destino,
    required this.ubicacionOrigen,
    required this.ubicacionDestino,
    required this.estado,
    this.vehiculoId,
    this.choferId,
    required this.creado,
  });

  factory GuiaDto.fromJson(Map<String, dynamic> json) =>
      _$GuiaDtoFromJson(json);

  final String id;
  final String empresaId;
  final String rubroCliente;
  final String tipoCarga;
  final double pesoCarga;

  /// `YYYY-MM-DD`.
  final String fecha;
  final String origen;
  final String destino;
  final CoordenadaDto ubicacionOrigen;
  final CoordenadaDto ubicacionDestino;
  final String estado;
  final String? vehiculoId;
  final String? choferId;
  final DateTime creado;
}

@JsonSerializable(createToJson: false)
class CoordenadaDto {
  const CoordenadaDto({required this.latitud, required this.longitud});

  factory CoordenadaDto.fromJson(Map<String, dynamic> json) =>
      _$CoordenadaDtoFromJson(json);

  final double latitud;
  final double longitud;
}
