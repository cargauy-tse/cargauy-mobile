import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/services/ubicacion/servicio_ubicacion.dart';

part 'ubicacion_mapa_view_model.g.dart';

/// Si el mapa puede mostrar la ubicación del dispositivo. Pide el permiso al
/// abrir el mapa si todavía no se pidió.
@riverpod
Future<bool> ubicacionEnMapa(Ref ref) =>
    ref.watch(servicioUbicacionProvider).ubicacionDisponible();
