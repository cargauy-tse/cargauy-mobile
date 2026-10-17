import 'dart:convert';
import 'dart:typed_data';

import 'package:carga_uy/data/services/secure/almacenamiento_seguro.dart';
import 'package:carga_uy/data/services/secure/models/sesion_guardada.dart';
import 'package:carga_uy/data/services/remote/navegador_auth.dart';
import 'package:dio/dio.dart';

/// [AlmacenamientoSeguro] en memoria (sin canales de plataforma).
class AlmacenamientoSeguroFalso implements AlmacenamientoSeguro {
  AlmacenamientoSeguroFalso([this.sesion]);

  SesionGuardada? sesion;

  @override
  Future<SesionGuardada?> leerSesion() async => sesion;

  @override
  Future<void> guardarSesion(SesionGuardada sesion) async =>
      this.sesion = sesion;

  @override
  Future<void> borrarSesion() async => sesion = null;
}

/// Devuelve [retorno] como si el navegador hubiera vuelto a la app.
class NavegadorAuthFalso implements NavegadorAuth {
  NavegadorAuthFalso(this.retorno);

  final Uri? retorno;
  Uri? urlAbierta;

  @override
  Future<Uri?> autenticar(Uri url, {required String esquemaRetorno}) async {
    urlAbierta = url;
    return retorno;
  }
}

/// Request recibido por [AdaptadorHttpFalso].
typedef RequestFalso = ({
  String metodo,
  String ruta,
  Map<String, dynamic> headers,
  Object? cuerpo,
});

/// Adaptador de Dio que responde con [responder] y registra los requests.
class AdaptadorHttpFalso implements HttpClientAdapter {
  AdaptadorHttpFalso(this.responder);

  final (int, Object?) Function(RequestFalso request) responder;
  final requests = <RequestFalso>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final request = (
      metodo: options.method,
      ruta: options.path,
      headers: Map<String, dynamic>.of(options.headers),
      cuerpo: options.data,
    );
    requests.add(request);
    final (estado, cuerpo) = responder(request);
    return ResponseBody.fromString(
      cuerpo == null ? '' : jsonEncode(cuerpo),
      estado,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Map<String, dynamic> sesionJson({String? token, DateTime? expiraEn}) => {
  'token': ?token,
  if (token != null) 'tipo': 'Bearer',
  'expiraEn': (expiraEn ?? DateTime.utc(2099)).toIso8601String(),
  'rol': 'CHOFER',
  'ci': '12345678',
  'nombre': 'Ana',
  'apellido': 'Pérez',
};

SesionGuardada sesionGuardada({String token = 'tok', DateTime? expiraEn}) =>
    SesionGuardada(
      token: token,
      expiraEn: expiraEn ?? DateTime.utc(2099),
      rol: 'CHOFER',
      ci: '12345678',
      nombre: 'Ana',
      apellido: 'Pérez',
    );

Map<String, dynamic> errorJson(int estado, String codigo) => {
  'estado': estado,
  'codigo': codigo,
  'mensaje': 'msg',
  'detalles': <Object>[],
};
