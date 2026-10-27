import 'package:json_annotation/json_annotation.dart';

part 'ruta_guia_dto.g.dart';

/// Cuerpo de `GET /guias/{id}/ruta`: la ruta esperada que calculó el backend
/// con Google Routes API al crear o modificar la guía.
@JsonSerializable(createToJson: false)
class RutaGuiaDto {
  const RutaGuiaDto({
    required this.polilinea,
    required this.distanciaKm,
    required this.duracionSegundos,
  });

  factory RutaGuiaDto.fromJson(Map<String, dynamic> json) =>
      _$RutaGuiaDtoFromJson(json);

  /// *Encoded Polyline* de Google, precisión 5.
  final String polilinea;
  final double distanciaKm;
  final int duracionSegundos;
}
