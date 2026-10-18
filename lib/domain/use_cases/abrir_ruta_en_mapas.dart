import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/coordenada.dart';

part 'abrir_ruta_en_mapas.g.dart';

@riverpod
AbrirRutaEnMapas abrirRutaEnMapas(Ref ref) => AbrirRutaEnMapas();

typedef AbridorUrl = Future<bool> Function(Uri url, {LaunchMode mode});

/// Abre la app de mapas del teléfono con indicaciones para llegar en auto a
/// un destino, desde la ubicación actual.
class AbrirRutaEnMapas {
  AbrirRutaEnMapas({this._plataforma, AbridorUrl? abrirUrl})
    : _abrirUrl = abrirUrl ?? launchUrl;

  /// `null` usa la del dispositivo.
  final TargetPlatform? _plataforma;
  final AbridorUrl _abrirUrl;

  /// `false` si no hay ninguna app que pueda abrir la ruta.
  Future<bool> call(Coordenada destino) async {
    try {
      return await _abrirUrl(
        urlRuta(destino),
        mode: LaunchMode.externalApplication,
      );
    } on PlatformException {
      return false;
    }
  }

  /// En iOS Apple Maps, la app por defecto. En el resto el link universal de
  /// Google Maps, que abre la app de mapas que lo atienda (o el navegador).
  @visibleForTesting
  Uri urlRuta(Coordenada destino) {
    final punto = '${destino.latitud},${destino.longitud}';
    return switch (_plataforma ?? defaultTargetPlatform) {
      TargetPlatform.iOS || TargetPlatform.macOS => Uri.https(
        'maps.apple.com',
        '/',
        {'daddr': punto, 'dirflg': 'd'},
      ),
      _ => Uri.https('www.google.com', '/maps/dir/', {
        'api': '1',
        'destination': punto,
        'travelmode': 'driving',
      }),
    };
  }
}
