import 'package:freezed_annotation/freezed_annotation.dart';

part 'vehiculo.freezed.dart';

/// Vehículo asignado a una guía.
@freezed
abstract class Vehiculo with _$Vehiculo {
  const factory Vehiculo({
    required String id,
    required String matricula,
    required String marca,
    required String modelo,

    /// En kg.
    required double peso,

    /// Carga máxima, en kg.
    required double capacidad,
    required String empresaId,
  }) = _Vehiculo;
}
