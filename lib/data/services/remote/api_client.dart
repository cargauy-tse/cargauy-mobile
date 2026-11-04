import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../config/env.dart';
import '../../../utils/formato_fecha.dart';
import '../../../utils/logger.dart';
import '../../../utils/traza.dart';
import '../../repositories/repositorio_auth.dart';
import 'dtos/empresa_dto.dart';
import 'dtos/evento_dto.dart';
import 'dtos/guia_dto.dart';
import 'dtos/pagina_dto.dart';
import 'dtos/ruta_guia_dto.dart';
import 'dtos/sesion_dto.dart';
import 'dtos/vehiculo_dto.dart';

part 'api_client.g.dart';

/// El token se lee del [RepositorioAuth] en cada request (con `ref.read`
/// dentro de los callbacks, para no crear un ciclo entre providers).
@Riverpod(keepAlive: true)
ApiClient apiClient(Ref ref) => ApiClient(
  obtenerToken: () => ref.read(repositorioAuthProvider).token,
  alRecibirNoAutorizado: () =>
      ref.read(repositorioAuthProvider).cerrarSesion(forzado: true),
);

/// HTTP client for the CargaUY backend.
///
/// Only used by repositories / the sync process — the UI reads from the
/// local database, never directly from the network.
class ApiClient {
  ApiClient({
    Dio? dio,
    String? baseUrl,
    String? Function()? obtenerToken,
    void Function()? alRecibirNoAutorizado,
  }) : dio =
           dio ??
           Dio(
             BaseOptions(
               baseUrl: baseUrl ?? Env.apiBaseUrl,
               connectTimeout: const Duration(seconds: 10),
               receiveTimeout: const Duration(seconds: 20),
               contentType: Headers.jsonContentType,
             ),
           ) {
    this.dio.interceptors
      ..add(
        InterceptorAutenticacion(
          obtenerToken: obtenerToken ?? () => null,
          alRecibirNoAutorizado: alRecibirNoAutorizado ?? () {},
        ),
      )
      ..add(InterceptorTraza());
  }

  /// Deep link al que el backend redirige al terminar el login con gub.uy.
  /// Este valor exacto está en la allow-list del backend.
  static const esquemaRetorno = 'cargauy';
  static const urlRetorno = '$esquemaRetorno://auth';

  final Dio dio;

  /// URL que se abre en el navegador del sistema para iniciar el login.
  Uri urlLoginGubuy({required String challenge}) {
    final base = Uri.parse(dio.options.baseUrl);
    // Se codifica a mano porque `Uri.queryParameters` deja `:` y `/` sin
    // codificar, y el backend espera `returnTo` codificado.
    final query = {
      'returnTo': urlRetorno,
      'rol': 'CHOFER',
      'challenge': challenge,
    }.entries.map((e) => '${e.key}=${Uri.encodeQueryComponent(e.value)}');
    return base.replace(
      path: '${base.path}/auth/gubuy/login',
      query: query.join('&'),
    );
  }

  /// Canjea el ticket de un solo uso por el JWT. Nunca reintentar: el ticket
  /// se consume en cualquier intento, incluso uno fallido.
  Future<SesionDto> canjearTicket({
    required String ticket,
    required String verifier,
  }) async {
    final respuesta = await dio.post<Map<String, dynamic>>(
      '/auth/gubuy/canje',
      data: {'ticket': ticket, 'verifier': verifier},
    );
    return SesionDto.fromJson(respuesta.data!);
  }

  /// Datos de la sesión actual (sin token).
  Future<SesionDto> obtenerSesion() async {
    final respuesta = await dio.get<Map<String, dynamic>>('/auth/me');
    return SesionDto.fromJson(respuesta.data!);
  }

  /// Una página ([pagina] empieza en 1) de las guías del chofer, de todas sus
  /// empresas: las vigentes (`INCOMPLETA`, `PENDIENTE`, `EN_CURSO`) de la más
  /// vieja a la más nueva, o si no [vigentes] las `FINALIZADA` y
  /// `NO_REALIZADA` de la más nueva a la más vieja. Con [fechaDesde], solo
  /// las de ese día en adelante.
  Future<PaginaDto<GuiaDto>> listarMisGuias({
    required int pagina,
    bool vigentes = true,
    DateTime? fechaDesde,
    int tamanio = 100,
  }) async {
    final respuesta = await dio.get<Map<String, dynamic>>(
      '/guias/mias',
      queryParameters: {
        'vigentes': '$vigentes',
        if (fechaDesde != null) 'fechaDesde': formatearDia(fechaDesde),
        'page': pagina,
        'size': tamanio,
        'sort': vigentes ? 'fecha,asc' : 'fecha,desc',
      },
    );
    return PaginaDto.fromJson(
      respuesta.data!,
      (json) => GuiaDto.fromJson(json! as Map<String, dynamic>),
    );
  }

  /// Empresas para las que trabaja el chofer. No es paginado.
  Future<List<EmpresaDto>> listarMisEmpresas() async {
    final respuesta = await dio.get<List<dynamic>>('/empresas/mias');
    return [
      for (final json in respuesta.data!)
        EmpresaDto.fromJson(json as Map<String, dynamic>),
    ];
  }

  /// Vehículo de una de las empresas del chofer.
  Future<VehiculoDto> obtenerVehiculo(String id) async {
    final respuesta = await dio.get<Map<String, dynamic>>('/vehiculos/$id');
    return VehiculoDto.fromJson(respuesta.data!);
  }

  /// Ruta esperada de la guía. 404 con código `RUTA_NO_ENCONTRADA` si el
  /// backend no tiene ruta para ella.
  Future<RutaGuiaDto> obtenerRuta(String guiaId) async {
    final respuesta = await dio.get<Map<String, dynamic>>(
      '/guias/$guiaId/ruta',
    );
    return RutaGuiaDto.fromJson(respuesta.data!);
  }

  /// Eventos del viaje de la guía, en orden cronológico. No es paginado.
  Future<List<EventoDto>> listarEventos(String guiaId) async {
    final respuesta = await dio.get<List<dynamic>>('/guias/$guiaId/eventos');
    return [
      for (final json in respuesta.data!)
        EventoDto.fromJson(json as Map<String, dynamic>),
    ];
  }

  /// Registra un evento. Es idempotente por `evento['id']`: si ya existe en
  /// la guía responde 200 con el existente (sin volver a validar ni guardar
  /// [fotos]). Con [fotos] (rutas absolutas) va como multipart.
  Future<EventoDto> registrarEvento(
    String guiaId,
    Map<String, Object?> evento, {
    List<String> fotos = const [],
  }) async {
    final Object cuerpo;
    if (fotos.isEmpty) {
      cuerpo = evento;
    } else {
      // Dio arma el Content-Type (con el boundary) para FormData.
      // Partes armadas a mano: `FormData.fromMap` puede renombrar las listas
      // a `archivos[]`.
      cuerpo = FormData()
        ..fields.add(MapEntry('evento', jsonEncode(evento)))
        ..files.addAll([
          for (final f in fotos)
            MapEntry('archivos', await MultipartFile.fromFile(f)),
        ]);
    }
    final respuesta = await dio.post<Map<String, dynamic>>(
      '/guias/$guiaId/eventos',
      data: cuerpo,
    );
    return EventoDto.fromJson(respuesta.data!);
  }
}

/// Agrega `Authorization: Bearer <token>` a cada request y avisa cuando el
/// backend rechaza el token (401), para cerrar la sesión.
class InterceptorAutenticacion extends Interceptor {
  InterceptorAutenticacion({
    required this.obtenerToken,
    required this.alRecibirNoAutorizado,
  });

  final String? Function() obtenerToken;
  final void Function() alRecibirNoAutorizado;

  static const _cabecera = 'Authorization';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = obtenerToken();
    if (token != null) options.headers[_cabecera] = 'Bearer $token';
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Solo cuenta un 401 de un request enviado con el token vigente: uno sin
    // token (por ejemplo, el canje del ticket) o con un token anterior no
    // invalida la sesión actual.
    final token = obtenerToken();
    final enviado = err.requestOptions.headers[_cabecera];
    if (err.response?.statusCode == 401 &&
        token != null &&
        enviado == 'Bearer $token') {
      alRecibirNoAutorizado();
    }
    handler.next(err);
  }
}

/// Manda en cada request el header `traceparent` con la traza de la operación
/// en curso ([Traza.ejecutar]) o, si no hay, con una nueva, para que el
/// backend loguee con el mismo `traceId`. Loguea cada request al terminar,
/// con esa traza.
class InterceptorTraza extends Interceptor {
  static const _log = Logger('ApiClient');
  static const _claveExtra = 'traza';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final traza = Traza.actual ?? Traza.nueva();
    options.extra[_claveExtra] = traza;
    options.headers[Traza.cabecera] = traza.traceparent;
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final options = response.requestOptions;
    _registrar(
      options,
      () => _log.info(
        '${options.method} ${options.path} -> ${response.statusCode}',
      ),
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final options = err.requestOptions;
    final estado = err.response?.statusCode;
    _registrar(
      options,
      () => _log.warning(
        '${options.method} ${options.path} -> ${estado ?? err.type.name}',
      ),
    );
    handler.next(err);
  }

  static void _registrar(RequestOptions options, void Function() log) {
    switch (options.extra[_claveExtra]) {
      case final Traza traza:
        traza.ejecutar(log);
      default:
        log();
    }
  }
}
