import 'dart:async';

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/models/error_autenticacion.dart';
import '../../domain/models/sesion.dart';
import '../../utils/logger.dart';
import '../../utils/pkce.dart';
import '../../utils/result.dart';
import '../services/local/app_database.dart';
import '../services/secure/almacenamiento_seguro.dart';
import '../services/secure/models/sesion_guardada.dart';
import '../services/remote/api_client.dart';
import '../services/remote/dtos/error_api_dto.dart';
import '../services/remote/dtos/sesion_dto.dart';
import '../services/remote/navegador_auth.dart';

part 'repositorio_auth.g.dart';

@Riverpod(keepAlive: true)
RepositorioAuth repositorioAuth(Ref ref) {
  final repositorio = RepositorioAuth(
    almacenamiento: ref.watch(almacenamientoSeguroProvider),
    baseDeDatos: ref.watch(appDatabaseProvider),
    api: () => ref.read(apiClientProvider),
    navegador: ref.watch(navegadorAuthProvider),
  );
  ref.onDispose(repositorio.dispose);
  return repositorio;
}

/// Sesión del chofer: login con gub.uy, persistencia del token y logout.
///
/// La sesión se lee del almacenamiento seguro una vez al arrancar
/// ([inicializar]) y queda en memoria; tener token equivale a estar
/// autenticado. Nunca registra en logs el token, el ticket ni el verifier.
class RepositorioAuth {
  RepositorioAuth({
    required this._almacenamiento,
    required this._baseDeDatos,
    required this._api,
    required this._navegador,
    DateTime Function()? ahora,
  }) : _ahora = ahora ?? DateTime.now;

  static const _log = Logger('RepositorioAuth');

  final AlmacenamientoSeguro _almacenamiento;
  // Los datos locales son del usuario: se borran al cerrar o iniciar sesión.
  final AppDatabase _baseDeDatos;
  // Se obtiene en cada uso porque el ApiClient a su vez lee el token de este
  // repositorio.
  final ApiClient Function() _api;
  final NavegadorAuth _navegador;
  final DateTime Function() _ahora;

  final _cambios = StreamController<bool>.broadcast();
  SesionGuardada? _sesion;

  bool get estaAutenticado => _sesion != null;

  /// Emite cada vez que cambia [estaAutenticado].
  Stream<bool> get cambiosAutenticacion => _cambios.stream;

  /// Token vigente, solo para el `ApiClient`.
  String? get token => _sesion?.token;

  Sesion? get sesionActual => switch (_sesion) {
    null => null,
    final s => Sesion(
      expiraEn: s.expiraEn,
      rol: s.rol,
      ci: s.ci,
      nombre: s.nombre,
      apellido: s.apellido,
    ),
  };

  /// Restaura la sesión guardada. Si existe, la valida contra `/auth/me` en
  /// segundo plano: un 401 cierra la sesión (vía el interceptor) y un error
  /// de red se ignora para poder usar la app sin conexión.
  Future<void> inicializar() async {
    final SesionGuardada? guardada;
    try {
      guardada = await _almacenamiento.leerSesion();
    } on Exception catch (e, st) {
      _log.warning('No se pudo leer la sesión guardada', e, st);
      return;
    }
    if (guardada == null) return;
    if (!guardada.expiraEn.isAfter(_ahora())) {
      await _almacenamiento.borrarSesion();
      return;
    }
    _sesion = guardada;
    unawaited(_refrescarSesion());
  }

  Future<void> _refrescarSesion() async {
    final token = this.token;
    try {
      final dto = await _api().obtenerSesion();
      // La sesión pudo cambiar (logout o nuevo login) mientras tanto.
      if (token == null || token != this.token) return;
      await _establecer(_aGuardada(dto, token));
    } on DioException catch (e) {
      // El 401 ya lo maneja el interceptor.
      _log.info('No se pudo refrescar la sesión: ${e.type}');
    } on Exception catch (e, st) {
      _log.warning('Respuesta inesperada de /auth/me', e, st);
    }
  }

  /// Ejecuta el login completo con gub.uy. No reintenta: ante cualquier
  /// error, el siguiente intento empieza de cero con un par PKCE nuevo.
  Future<Result<Sesion>> iniciarSesion() async {
    final api = _api();
    final pkce = generarParPkce();

    final Uri? retorno;
    try {
      retorno = await _navegador.autenticar(
        api.urlLoginGubuy(challenge: pkce.challenge),
        esquemaRetorno: ApiClient.esquemaRetorno,
      );
    } on Exception catch (e, st) {
      _log.warning('No se pudo abrir la sesión de autenticación', e, st);
      return const Result.error(
        ErrorAutenticacion(TipoErrorAutenticacion.desconocido),
      );
    }
    if (retorno == null) {
      return const Result.error(
        ErrorAutenticacion(TipoErrorAutenticacion.cancelado),
      );
    }

    // `ticket` y `error` vienen en el fragmento (después de `#`).
    final Map<String, String> parametros;
    try {
      parametros = Uri.splitQueryString(retorno.fragment);
    } on FormatException {
      return const Result.error(
        ErrorAutenticacion(TipoErrorAutenticacion.desconocido),
      );
    }
    final codigoError = parametros['error'];
    if (codigoError != null) {
      _log.info('Login rechazado por el backend: $codigoError');
      return Result.error(
        ErrorAutenticacion(TipoErrorAutenticacion.desdeCodigo(codigoError)),
      );
    }
    final ticket = parametros['ticket'];
    if (ticket == null || ticket.isEmpty) {
      return const Result.error(
        ErrorAutenticacion(TipoErrorAutenticacion.desconocido),
      );
    }

    final SesionDto dto;
    try {
      dto = await api.canjearTicket(ticket: ticket, verifier: pkce.verifier);
    } on DioException catch (e) {
      return Result.error(ErrorAutenticacion(_tipoDeErrorCanje(e)));
    } on Exception catch (e, st) {
      _log.warning('Respuesta inesperada del canje', e, st);
      return const Result.error(
        ErrorAutenticacion(TipoErrorAutenticacion.desconocido),
      );
    }
    final token = dto.token;
    if (token == null || token.isEmpty) {
      return const Result.error(
        ErrorAutenticacion(TipoErrorAutenticacion.desconocido),
      );
    }

    try {
      // Puede haber datos de otro usuario si su sesión venció sin logout
      // (inicializar la descarta sin emitir). Los eventos sin enviar del
      // mismo chofer se conservan para enviarlos con la sesión nueva.
      await _baseDeDatos.borrarTodo(conservarEventosDe: dto.ci);
      await _establecer(_aGuardada(dto, token));
    } on Exception catch (e, st) {
      _log.severe('No se pudo guardar la sesión', e, st);
      return const Result.error(
        ErrorAutenticacion(TipoErrorAutenticacion.desconocido),
      );
    }
    return Result.ok(sesionActual!);
  }

  /// Logout local: borra el token guardado y los datos locales. No llama a
  /// `/auth/logout`.
  ///
  /// [forzado] es cuando el backend rechaza el token (vencido o revocado):
  /// el chofer no eligió salir, así que se conservan sus eventos sin enviar
  /// hasta que vuelva a iniciar sesión.
  Future<void> cerrarSesion({bool forzado = false}) async {
    final ci = _sesion?.ci;
    if (ci == null) return;
    _sesion = null;
    _cambios.add(false);
    try {
      await _almacenamiento.borrarSesion();
    } on Exception catch (e, st) {
      _log.severe('No se pudo borrar la sesión guardada', e, st);
    }
    try {
      await _baseDeDatos.borrarTodo(conservarEventosDe: forzado ? ci : null);
    } on Exception catch (e, st) {
      _log.severe('No se pudieron borrar los datos locales', e, st);
    }
  }

  Future<void> dispose() => _cambios.close();

  Future<void> _establecer(SesionGuardada sesion) async {
    await _almacenamiento.guardarSesion(sesion);
    final antes = estaAutenticado;
    _sesion = sesion;
    if (!antes) _cambios.add(true);
  }

  SesionGuardada _aGuardada(SesionDto dto, String token) => SesionGuardada(
    token: token,
    expiraEn: dto.expiraEn,
    rol: dto.rol,
    ci: dto.ci,
    nombre: dto.nombre,
    apellido: dto.apellido,
  );

  TipoErrorAutenticacion _tipoDeErrorCanje(DioException e) {
    final datos = e.response?.data;
    if (datos is Map<String, dynamic>) {
      try {
        return TipoErrorAutenticacion.desdeCodigo(
          ErrorApiDto.fromJson(datos).codigo,
        );
      } on Object {
        // Cuerpo con otro formato: se decide por el tipo de error.
      }
    }
    return switch (e.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.connectionError => TipoErrorAutenticacion.sinConexion,
      _ when e.response?.statusCode == 401 =>
        TipoErrorAutenticacion.ticketInvalido,
      _ => TipoErrorAutenticacion.desconocido,
    };
  }
}
