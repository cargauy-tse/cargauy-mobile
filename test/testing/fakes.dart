import 'dart:convert';
import 'dart:typed_data';

import 'package:carga_uy/data/services/local/app_database.dart';
import 'package:carga_uy/data/services/secure/almacenamiento_seguro.dart';
import 'package:carga_uy/data/services/secure/models/sesion_guardada.dart';
import 'package:carga_uy/data/services/remote/navegador_auth.dart';
import 'package:carga_uy/domain/models/enums_evento.dart';
import 'package:carga_uy/domain/use_cases/elegir_fotos.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show Value;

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
  Map<String, dynamic> query,
  Map<String, dynamic> headers,
  Object? cuerpo,
});

/// Adaptador de Dio que responde con [responder] y registra los requests.
/// Si se pasa [esperar], cada respuesta sale recién cuando completa.
class AdaptadorHttpFalso implements HttpClientAdapter {
  AdaptadorHttpFalso(this.responder, {this.esperar});

  final (int, Object?) Function(RequestFalso request) responder;
  final Future<void> Function()? esperar;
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
      query: Map<String, dynamic>.of(options.queryParameters),
      headers: Map<String, dynamic>.of(options.headers),
      cuerpo: options.data,
    );
    requests.add(request);
    await esperar?.call();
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

Map<String, dynamic> guiaJson({
  String id = 'g1',
  String empresaId = 'e1',
  String estado = 'PENDIENTE',
  String fecha = '2026-10-20',
  String origen = 'Montevideo',
  String destino = 'Salto',
  String tipoCarga = 'GENERAL',
  String? vehiculoId = 'v1',
}) => {
  'id': id,
  'empresaId': empresaId,
  'rubroCliente': 'ALIMENTOS',
  'tipoCarga': tipoCarga,
  'pesoCarga': 15000.5,
  'fecha': fecha,
  'origen': origen,
  'destino': destino,
  'ubicacionOrigen': {'latitud': -34.9, 'longitud': -56.2},
  'ubicacionDestino': {'latitud': -31.4, 'longitud': -57.9},
  'estado': estado,
  'vehiculoId': vehiculoId,
  'choferId': 'c1',
  'creado': '2026-10-01T12:00:00Z',
};

Map<String, dynamic> paginaJson(
  List<Map<String, dynamic>> contenido, {
  int page = 1,
  int totalPaginas = 1,
  int? totalElementos,
}) => {
  'contenido': contenido,
  'page': page,
  'size': 100,
  'totalElementos': totalElementos ?? contenido.length,
  'totalPaginas': totalPaginas,
};

Map<String, dynamic> empresaJson({
  String id = 'e1',
  String nombre = 'Transportes SA',
}) => {'id': id, 'nombre': nombre, 'numero': '123', 'rubro': 'ALIMENTOS'};

Map<String, dynamic> vehiculoJson({
  String id = 'v1',
  String matricula = 'SBC 4821',
}) => {
  'id': id,
  'matricula': matricula,
  'marca': 'Volvo',
  'modelo': 'FH',
  'peso': 8000,
  'capacidad': 25000.5,
  'empresaId': 'e1',
  'itv': null,
  'pnc': null,
};

Map<String, dynamic> eventoJson({
  String id = 'ev1',
  String guiaId = 'g1',
  String tipo = 'CARGA',
  String timestamp = '2026-10-16T15:00:00Z',
  double? peso = 1200.5,
  String? descripcion,
  List<Map<String, dynamic>>? archivos,
  bool? autogenerado,
  Map<String, double>? ubicacion,
}) => {
  'id': id,
  'guiaId': guiaId,
  'tipo': tipo,
  'timestamp': timestamp,
  'peso': peso,
  'descripcion': descripcion,
  'archivos': archivos,
  'autogenerado': autogenerado,
  'ubicacion': ubicacion,
  'creado': timestamp,
};

/// Fila de la tabla de eventos, por defecto una carga pendiente.
EventosCompanion filaEvento(
  String id, {
  String guiaId = 'g1',
  TipoEvento tipo = TipoEvento.carga,
  EstadoEnvioEvento estado = EstadoEnvioEvento.pendiente,
  DateTime? timestamp,
  int orden = 0,
  String choferCi = '12345678',
}) => EventosCompanion.insert(
  id: id,
  guiaId: guiaId,
  tipo: tipo,
  timestamp: timestamp ?? DateTime.utc(2026, 10, 16, 15),
  peso: Value(tipo == TipoEvento.carga ? 1000.0 : null),
  estadoEnvio: estado,
  orden: orden,
  choferCi: choferCi,
);

/// Devuelve [fotos] (hasta el máximo pedido) sin abrir la galería.
class ElegirFotosFalso implements ElegirFotos {
  ElegirFotosFalso(this.fotos);

  List<String> fotos;
  final pedidos = <int>[];

  @override
  Future<List<String>> call({required int maximo}) async {
    pedidos.add(maximo);
    return fotos.take(maximo).toList();
  }
}

/// (-34.9, -56.2), (-32.8, -56.5), (-31.4, -57.9): de Montevideo a Salto.
const polilineaMontevideoSalto = '~k_tE~p_vI_dyK~qy@_mpG~lpG';

Map<String, dynamic> rutaJson({
  String polilinea = polilineaMontevideoSalto,
  double distanciaKm = 496.812,
  int duracionSegundos = 21600,
}) => {
  'polilinea': polilinea,
  'distanciaKm': distanciaKm,
  'duracionSegundos': duracionSegundos,
};
