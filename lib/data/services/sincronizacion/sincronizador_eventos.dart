import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../utils/logger.dart';
import '../../../utils/traza.dart';
import '../../repositories/repositorio_auth.dart';
import '../../repositories/repositorio_eventos.dart';
import '../../repositories/repositorio_guias.dart';
import '../local/almacen_fotos_eventos.dart';
import '../local/app_database.dart';
import '../local/daos/eventos_dao.dart';
import '../remote/api_client.dart';
import '../remote/dtos/error_api_dto.dart';

part 'sincronizador_eventos.g.dart';

/// Envía la cola al arrancar, al iniciar sesión, al volver la app al frente
/// y al recuperar la conexión (es solo una pista: lo que decide es el
/// resultado del request). Se mantiene vivo desde `App`.
@Riverpod(keepAlive: true)
SincronizadorEventos sincronizadorEventos(Ref ref) {
  final auth = ref.watch(repositorioAuthProvider);
  final sincronizador = SincronizadorEventos(
    dao: ref.watch(appDatabaseProvider).eventosDao,
    api: ref.watch(apiClientProvider),
    fotos: ref.watch(almacenFotosEventosProvider),
    puedeEnviar: () =>
        auth.token != null &&
        (auth.sesionActual?.expiraEn.isAfter(DateTime.now()) ?? false),
    alEnviar: () => ref.read(repositorioGuiasProvider).refrescar(),
  );

  void solicitar() => unawaited(sincronizador.solicitar());

  final sesion = auth.cambiosAutenticacion.listen((autenticado) {
    if (autenticado) solicitar();
  });
  final conexion = ref.watch(conectividadProvider).onConnectivityChanged.listen(
    (tipos) {
      if (tipos.any((t) => t != ConnectivityResult.none)) solicitar();
    },
  );
  final ciclo = AppLifecycleListener(onResume: solicitar);
  ref.onDispose(() {
    sincronizador.cerrar();
    unawaited(sesion.cancel());
    unawaited(conexion.cancel());
    ciclo.dispose();
  });

  solicitar();
  unawaited(ref.read(repositorioEventosProvider).borrarFotosHuerfanas());
  return sincronizador;
}

@Riverpod(keepAlive: true)
Connectivity conectividad(Ref ref) => Connectivity();

/// Envía los eventos pendientes al backend. No depende de Flutter ni de
/// Riverpod para poder usarse también desde un proceso en segundo plano.
///
/// Por guía, de a uno y en el orden en que se registraron, siempre con el
/// mismo id (el backend descarta los repetidos):
/// - 2xx: enviado.
/// - 4xx: rechazado (reintentar no sirve); se sigue con el siguiente.
/// - 401: se corta todo hasta que vuelva a iniciar sesión.
/// - 408, 429, 5xx o sin red: queda pendiente, no se envían los siguientes
///   de esa guía y se reintenta más tarde.
class SincronizadorEventos {
  SincronizadorEventos({
    required this._dao,
    required this._api,
    required this._fotos,
    required this._puedeEnviar,
    required this._alEnviar,
    this._esperaInicial = const Duration(seconds: 5),
    this._esperaMaxima = const Duration(minutes: 5),
  });

  static const _log = Logger('SincronizadorEventos');

  final EventosDao _dao;
  final ApiClient _api;
  final AlmacenFotosEventos _fotos;

  /// Si hay una sesión vigente con la que enviar.
  final bool Function() _puedeEnviar;

  /// Después de enviar algo (p. ej. para refrescar el estado de las guías).
  final Future<void> Function() _alEnviar;
  final Duration _esperaInicial;
  final Duration _esperaMaxima;

  Future<void>? _enCurso;
  bool _otraPasada = false;
  Timer? _reintento;
  Duration? _espera;
  bool _cerrado = false;

  /// Envía lo pendiente. Si ya hay un envío en curso, hace una pasada más al
  /// terminar (pudo haberse registrado algo después de leer la cola).
  Future<void> solicitar() {
    if (_cerrado) return Future.value();
    if (_enCurso case final enCurso?) {
      _otraPasada = true;
      return enCurso;
    }
    return _enCurso = _correr().whenComplete(() => _enCurso = null);
  }

  void cerrar() {
    _cerrado = true;
    _reintento?.cancel();
  }

  Future<void> _correr() async {
    do {
      _otraPasada = false;
      await _pasada();
    } while (_otraPasada && !_cerrado);
  }

  Future<void> _pasada() async {
    if (!_puedeEnviar()) return;
    _reintento?.cancel();
    var enviados = 0;
    var reintentar = false;
    try {
      guias:
      for (final guiaId in await _dao.guiasConPendientes()) {
        while (true) {
          if (_cerrado || !_puedeEnviar()) break guias;
          final siguiente = await _dao.siguientePendiente(guiaId);
          if (siguiente == null) break;
          switch (await _enviar(siguiente.evento, siguiente.fotos)) {
            case _Resultado.enviado:
              enviados++;
            case _Resultado.rechazado:
              break;
            case _Resultado.reintentar:
              reintentar = true;
              continue guias;
            case _Resultado.detener:
              break guias;
          }
        }
      }
    } on Exception catch (e, st) {
      _log.severe('No se pudo leer o actualizar la cola de eventos', e, st);
      reintentar = true;
    }

    if (enviados > 0) {
      try {
        await _alEnviar();
      } on Exception catch (e, st) {
        _log.warning('Falló la acción posterior al envío', e, st);
      }
    }
    if (reintentar) {
      _programarReintento();
    } else {
      _espera = null;
    }
  }

  /// Cada envío es una operación propia: sus logs y el request llevan la
  /// misma traza, con la que el backend loguea el registro del evento y lo
  /// que dispare (p. ej. la auditoría del viaje al registrar el fin).
  Future<_Resultado> _enviar(FilaEvento evento, List<String> fotos) =>
      Traza.nueva().ejecutar(() => _enviarConTraza(evento, fotos));

  Future<_Resultado> _enviarConTraza(
    FilaEvento evento,
    List<String> fotos,
  ) async {
    final cuerpo = <String, Object?>{
      'tipo': evento.tipo.codigo,
      'id': evento.id,
      'timestamp': evento.timestamp.toUtc().toIso8601String(),
      'peso': ?evento.peso,
      'descripcion': ?evento.descripcion,
      if (evento.latitud case final latitud?)
        if (evento.longitud case final longitud?)
          'ubicacion': {'latitud': latitud, 'longitud': longitud},
    };
    final rutas = <String>[];
    for (final ruta in await _fotos.rutasAbsolutas(fotos)) {
      // Sin la foto el envío fallaría siempre y trabaría la cola: mejor el
      // incidente sin ella.
      if (await File(ruta).exists()) {
        rutas.add(ruta);
      } else {
        _log.warning(
          'Falta una foto del evento ${evento.id}, se envía sin ella',
        );
      }
    }

    try {
      await _api.registrarEvento(evento.guiaId, cuerpo, fotos: rutas);
    } on DioException catch (e) {
      final estado = e.response?.statusCode;
      if (e.type == DioExceptionType.badResponse && estado != null) {
        if (estado == 401) return _Resultado.detener;
        if (estado >= 400 && estado < 500 && estado != 408 && estado != 429) {
          final codigo = _codigoError(e);
          _log.info('Evento ${evento.id} rechazado: $estado $codigo');
          await _fotos.borrar(await _dao.marcarRechazado(evento.id, codigo));
          return _Resultado.rechazado;
        }
      }
      _log.info('No se pudo enviar el evento ${evento.id}: ${e.type} $estado');
      await _dao.incrementarIntentos(evento.id);
      return _Resultado.reintentar;
    } on TypeError catch (e, st) {
      // Respondió 2xx: lo registró aunque el cuerpo no sea el esperado.
      _log.warning('Respuesta inesperada al registrar un evento', e, st);
    }
    _log.info('Evento ${evento.id} (${evento.tipo.codigo}) enviado');
    await _fotos.borrar(await _dao.marcarEnviado(evento.id));
    return _Resultado.enviado;
  }

  void _programarReintento() {
    if (_cerrado) return;
    final anterior = _espera;
    _espera = anterior == null
        ? _esperaInicial
        : Duration(
            microseconds: min(
              anterior.inMicroseconds * 2,
              _esperaMaxima.inMicroseconds,
            ),
          );
    _reintento = Timer(_espera!, () => unawaited(solicitar()));
  }

  static String? _codigoError(DioException e) {
    final datos = e.response?.data;
    if (datos is! Map<String, dynamic>) return null;
    try {
      return ErrorApiDto.fromJson(datos).codigo;
    } on Object {
      return null;
    }
  }
}

enum _Resultado { enviado, rechazado, reintentar, detener }
