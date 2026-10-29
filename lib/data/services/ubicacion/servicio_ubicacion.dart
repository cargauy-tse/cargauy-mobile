import 'dart:async';

import 'package:geolocator/geolocator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../domain/models/coordenada.dart';
import '../../../utils/logger.dart';

part 'servicio_ubicacion.g.dart';

@Riverpod(keepAlive: true)
ServicioUbicacion servicioUbicacion(Ref ref) => ServicioUbicacion();

/// Ubicación del dispositivo, solo en primer plano. Nunca lanza: si no se
/// puede obtener (sin permiso, GPS apagado, sin señal) devuelve `null`.
class ServicioUbicacion {
  static const _log = Logger('ServicioUbicacion');

  /// Cuánto se espera por una ubicación nueva.
  static const _espera = Duration(seconds: 5);

  /// Antigüedad máxima de la última ubicación conocida para usarla en lugar
  /// de una nueva.
  static const _antiguedadMaxima = Duration(minutes: 2);

  /// Pide el permiso la primera vez (si el usuario no lo negó para siempre).
  Future<Coordenada?> ubicacionActual() async {
    try {
      if (!await _disponible()) return null;
      return _aCoordenada(await _posicion());
    } on Exception catch (e, st) {
      _log.warning('No se pudo obtener la ubicación', e, st);
      return null;
    }
  }

  /// Si la ubicación está activada y hay permiso para usarla. Pide el
  /// permiso la primera vez (si el usuario no lo negó para siempre).
  Future<bool> ubicacionDisponible() async {
    try {
      return await _disponible();
    } on Exception catch (e, st) {
      _log.warning('No se pudo verificar el permiso de ubicación', e, st);
      return false;
    }
  }

  Future<bool> _disponible() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      _log.info('Ubicación desactivada en el dispositivo');
      return false;
    }
    var permiso = await Geolocator.checkPermission();
    if (permiso == LocationPermission.denied) {
      permiso = await Geolocator.requestPermission();
    }
    if (permiso == LocationPermission.denied ||
        permiso == LocationPermission.deniedForever ||
        permiso == LocationPermission.unableToDetermine) {
      _log.info('Sin permiso de ubicación: $permiso');
      return false;
    }
    return true;
  }

  /// Una ubicación nueva o, si no llega a tiempo, la última conocida si es
  /// reciente.
  Future<Position?> _posicion() async {
    try {
      return await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: _espera,
        ),
      );
    } on TimeoutException {
      _log.info('No llegó una ubicación nueva a tiempo');
    }
    final ultima = await Geolocator.getLastKnownPosition();
    if (ultima == null ||
        DateTime.now().difference(ultima.timestamp) > _antiguedadMaxima) {
      return null;
    }
    return ultima;
  }

  static Coordenada? _aCoordenada(Position? posicion) => posicion == null
      ? null
      : Coordenada(latitud: posicion.latitude, longitud: posicion.longitude);
}
