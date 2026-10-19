import 'package:carga_uy/data/repositories/repositorio_guias.dart';
import 'package:carga_uy/data/services/local/app_database.dart';
import 'package:carga_uy/data/services/remote/api_client.dart';
import 'package:carga_uy/domain/models/enums_evento.dart';
import 'package:carga_uy/domain/models/enums_guia.dart';
import 'package:carga_uy/domain/models/error_sincronizacion.dart';
import 'package:carga_uy/domain/models/guia.dart';
import 'package:carga_uy/utils/result.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import '../testing/fakes.dart';
import '../testing/test_database.dart';

void main() {
  late AppDatabase db;
  late AdaptadorHttpFalso http;
  late RepositorioGuias repositorio;
  final ahora = DateTime.utc(2026, 10, 17, 12);

  RepositorioGuias crear(
    (int, Object?) Function(RequestFalso request) responder,
  ) {
    http = AdaptadorHttpFalso(responder);
    final api = ApiClient(
      dio: Dio(BaseOptions(baseUrl: 'https://api.test/api'))
        ..httpClientAdapter = http,
    );
    return repositorio = RepositorioGuias(
      dao: db.guiasDao,
      api: api,
      ahora: () => ahora,
    );
  }

  setUp(() => db = createTestDatabase());
  tearDown(() => db.close());

  Future<List<Guia>> guiasLocales() => repositorio.observarGuias().first;

  TipoErrorSincronizacion? tipoDeError(Result<void> resultado) =>
      switch (resultado) {
        Error(:final ErrorSincronizacion error) => error.tipo,
        _ => null,
      };

  test('trae todas las páginas de las vigentes y las guarda', () async {
    crear(
      (r) => switch (r.query['page']) {
        1 => (200, paginaJson([guiaJson(id: 'a')], totalPaginas: 2)),
        _ => (200, paginaJson([guiaJson(id: 'b')], page: 2, totalPaginas: 2)),
      },
    );

    final resultado = await repositorio.refrescar();

    expect(resultado, isA<Ok<void>>());
    expect(http.requests.map((r) => r.ruta), ['/guias/mias', '/guias/mias']);
    expect(http.requests.first.query, {
      'vigentes': 'true',
      'page': 1,
      'size': 100,
      'sort': 'fecha,asc',
    });
    final guias = await guiasLocales();
    expect(guias.map((g) => g.id), unorderedEquals(['a', 'b']));
    expect(
      (await repositorio.observarUltimaSincronizacion().first)?.toUtc(),
      ahora,
    );

    final a = guias.firstWhere((g) => g.id == 'a');
    expect(a.estado, EstadoGuia.pendiente);
    expect(a.fecha, DateTime(2026, 10, 20));
    expect(a.ubicacionDestino.latitud, -31.4);
    expect(a.pesoCarga, 15000.5);
  });

  test('borra las que ya no vienen (desasignadas)', () async {
    var contenido = [guiaJson(id: 'a'), guiaJson(id: 'b')];
    crear((_) => (200, paginaJson(contenido)));
    await repositorio.refrescar();

    contenido = [guiaJson(id: 'b')];
    await repositorio.refrescar();

    expect((await guiasLocales()).map((g) => g.id), ['b']);
  });

  test('si falla una página no toca los datos locales', () async {
    var fallar = false;
    crear(
      (r) => switch (r.query['page']) {
        1 => (
          200,
          paginaJson([guiaJson(id: fallar ? 'nueva' : 'a')], totalPaginas: 2),
        ),
        _ =>
          fallar
              ? (503, errorJson(503, 'X'))
              : (200, paginaJson([], page: 2, totalPaginas: 2)),
      },
    );
    await repositorio.refrescar();

    fallar = true;
    final resultado = await repositorio.refrescar();

    expect(tipoDeError(resultado), TipoErrorSincronizacion.servidor);
    expect((await guiasLocales()).map((g) => g.id), ['a']);
  });

  test('una guía con un estado desconocido se ignora sin borrarla', () async {
    var estado = 'PENDIENTE';
    crear((_) => (200, paginaJson([guiaJson(id: 'a', estado: estado)])));
    await repositorio.refrescar();

    estado = 'ESTADO_NUEVO';
    final resultado = await repositorio.refrescar();

    expect(resultado, isA<Ok<void>>());
    final guias = await guiasLocales();
    expect(guias.single.estado, EstadoGuia.pendiente);
  });

  test('sin conexión devuelve sinConexion', () async {
    crear(
      (_) => throw DioException.connectionError(
        requestOptions: RequestOptions(),
        reason: 'sin red',
      ),
    );

    expect(
      tipoDeError(await repositorio.refrescar()),
      TipoErrorSincronizacion.sinConexion,
    );
  });

  test('las llamadas concurrentes comparten el request', () async {
    crear((_) => (200, paginaJson([guiaJson()])));

    await Future.wait([repositorio.refrescar(), repositorio.refrescar()]);

    expect(http.requests, hasLength(1));
  });

  test('observarGuiaEnCurso cuenta el inicio y el fin sin enviar', () async {
    crear((_) => (200, paginaJson([guiaJson(id: 'g1'), guiaJson(id: 'g2')])));
    await repositorio.refrescar();
    expect(await repositorio.observarGuiaEnCurso().first, isNull);

    await db.eventosDao.insertar(
      filaEvento('i', guiaId: 'g2', tipo: TipoEvento.inicio),
      [],
    );
    expect((await repositorio.observarGuiaEnCurso().first)?.id, 'g2');

    await db.eventosDao.insertar(
      filaEvento('f', guiaId: 'g2', tipo: TipoEvento.fin),
      [],
    );
    expect(await repositorio.observarGuiaEnCurso().first, isNull);
  });

  test('estadoEfectivo adelanta el estado con los eventos locales', () {
    EstadoGuia efectivo(
      EstadoGuia e, {
      bool inicio = false,
      bool fin = false,
    }) => estadoEfectivo(e, conInicio: inicio, conFin: fin);

    expect(efectivo(EstadoGuia.pendiente), EstadoGuia.pendiente);
    expect(efectivo(EstadoGuia.pendiente, inicio: true), EstadoGuia.enCurso);
    expect(efectivo(EstadoGuia.noRealizada, inicio: true), EstadoGuia.enCurso);
    expect(
      efectivo(EstadoGuia.enCurso, inicio: true, fin: true),
      EstadoGuia.finalizada,
    );
    // El servidor nunca retrocede por un evento local.
    expect(
      efectivo(EstadoGuia.finalizada, inicio: true),
      EstadoGuia.finalizada,
    );
  });
}
