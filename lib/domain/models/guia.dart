import 'package:freezed_annotation/freezed_annotation.dart';

import 'coordenada.dart';
import 'enums_guia.dart';

part 'guia.freezed.dart';

/// Guía de carga asignada al chofer, tal como la informó el servidor.
@freezed
abstract class Guia with _$Guia {
  const factory Guia({
    required String id,
    required String empresaId,

    /// `null` si el chofer ya no trabaja para la empresa: sus guías siguen
    /// apareciendo, pero la empresa no está en `/empresas/mias`.
    String? empresaNombre,
    required Rubro rubroCliente,
    required TipoCarga tipoCarga,

    /// En kg.
    required double pesoCarga,

    /// Día del viaje, a medianoche en hora local.
    required DateTime fecha,
    required String origen,
    required String destino,
    required Coordenada ubicacionOrigen,
    required Coordenada ubicacionDestino,
    required EstadoGuia estado,
    String? vehiculoId,
    String? choferId,
    required DateTime creado,
  }) = _Guia;
}
