import 'package:freezed_annotation/freezed_annotation.dart';

part 'coordenada.freezed.dart';

/// Punto geográfico en grados decimales (WGS 84).
@freezed
abstract class Coordenada with _$Coordenada {
  const factory Coordenada({
    required double latitud,
    required double longitud,
  }) = _Coordenada;
}
