import 'package:carga_uy/domain/models/coordenada.dart';
import 'package:carga_uy/domain/use_cases/abrir_ruta_en_mapas.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  const destino = Coordenada(latitud: -32.3, longitud: -58.08);

  test('en iOS abre Apple Maps con indicaciones en auto', () async {
    Uri? abierta;
    LaunchMode? modo;
    final abrir = AbrirRutaEnMapas(
      plataforma: TargetPlatform.iOS,
      abrirUrl: (url, {mode = LaunchMode.platformDefault}) async {
        abierta = url;
        modo = mode;
        return true;
      },
    );

    expect(await abrir(destino), isTrue);
    expect(
      abierta.toString(),
      'https://maps.apple.com/?daddr=-32.3%2C-58.08&dirflg=d',
    );
    expect(modo, LaunchMode.externalApplication);
  });

  test('en Android abre la ruta de Google Maps', () async {
    Uri? abierta;
    final abrir = AbrirRutaEnMapas(
      plataforma: TargetPlatform.android,
      abrirUrl: (url, {mode = LaunchMode.platformDefault}) async {
        abierta = url;
        return true;
      },
    );

    await abrir(destino);

    expect(abierta!.host, 'www.google.com');
    expect(abierta!.path, '/maps/dir/');
    expect(abierta!.queryParameters, {
      'api': '1',
      'destination': '-32.3,-58.08',
      'travelmode': 'driving',
    });
  });

  test('devuelve false si no se puede abrir', () async {
    final abrir = AbrirRutaEnMapas(
      plataforma: TargetPlatform.android,
      abrirUrl: (_, {mode = LaunchMode.platformDefault}) =>
          throw PlatformException(code: 'ACTIVITY_NOT_FOUND'),
    );

    expect(await abrir(destino), isFalse);
  });
}
