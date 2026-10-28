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
      (r) => switch ((r.query['vigentes'], r.query['page'])) {
        ('false', _) => (200, paginaJson([])),
        (_, 1) => (200, paginaJson([guiaJson(id: 'a')], totalPaginas: 2)),
        _ => (200, paginaJson([guiaJson(id: 'b')], page: 2, totalPaginas: 2)),
      },
    );

    final resultado = await repositorio.refrescar();

    expect(resultado, isA<Ok<void>>());
    final vigentes = http.requests.where((r) => r.query['vigentes'] == 'true');
    expect(vigentes.map((r) => r.ruta), ['/guias/mias', '/guias/mias']);
    expect(vigentes.first.query, {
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

    // Una para las vigentes y otra para el historial.
    expect(http.requests, hasLength(2));
  });

  group('historial', () {
    (int, Object?) servidor(
      RequestFalso r, {
      List<Map<String, dynamic>> vigentes = const [],
      List<Map<String, dynamic>> historial = const [],
    }) =>
        (200, paginaJson(r.query['vigentes'] == 'true' ? vigentes : historial));

    Future<List<String>> idsHistorial() async => [
      for (final g in await repositorio.observarGuias(historicas: true).first)
        g.id,
    ];

    test('pide las finalizadas de los últimos 30 días', () async {
      crear(servidor);

      await repositorio.refrescar();

      final pedido = http.requests.singleWhere(
        (r) => r.query['vigentes'] == 'false',
      );
      expect(pedido.query, {
        'vigentes': 'false',
        'fechaDesde': '2026-09-17',
        'page': 1,
        'size': 100,
        'sort': 'fecha,desc',
      });
    });

    test('guarda las finalizadas y no realizadas aparte', () async {
      crear(
        (r) => servidor(
          r,
          vigentes: [guiaJson(id: 'v')],
          historial: [
            guiaJson(id: 'f', estado: 'FINALIZADA', fecha: '2026-10-01'),
            guiaJson(id: 'n', estado: 'NO_REALIZADA', fecha: '2026-10-05'),
          ],
        ),
      );

      await repositorio.refrescar();

      expect((await guiasLocales()).map((g) => g.id), ['v']);
      expect(await idsHistorial(), ['n', 'f']);
    });

    test('conserva las anteriores al período aunque ya no vengan', () async {
      var historial = [
        guiaJson(id: 'vieja', estado: 'FINALIZADA', fecha: '2026-09-16'),
        guiaJson(id: 'reciente', estado: 'FINALIZADA', fecha: '2026-09-17'),
      ];
      crear((r) => servidor(r, historial: historial));
      await repositorio.refrescar();

      historial = [];
      await repositorio.refrescar();

      // La del 17/9 entra en el período: si no vino, se desasignó.
      expect(await idsHistorial(), ['vieja']);
    });

    test('si falla el historial no toca las vigentes', () async {
      var fallar = false;
      crear(
        (r) => fallar && r.query['vigentes'] == 'false'
            ? (503, errorJson(503, 'X'))
            : servidor(r, vigentes: [guiaJson(id: fallar ? 'nueva' : 'a')]),
      );
      await repositorio.refrescar();

      fallar = true;
      final resultado = await repositorio.refrescar();

      expect(tipoDeError(resultado), TipoErrorSincronizacion.servidor);
      expect((await guiasLocales()).map((g) => g.id), ['a']);
    });

    test('un fin sin enviar la pasa al historial', () async {
      crear((r) => servidor(r, vigentes: [guiaJson(id: 'g1')]));
      await repositorio.refrescar();

      await db.eventosDao.insertar(
        filaEvento('i', tipo: TipoEvento.inicio),
        [],
      );
      await db.eventosDao.insertar(filaEvento('f', tipo: TipoEvento.fin), []);

      expect(await guiasLocales(), isEmpty);
      final historial = await repositorio.observarGuias(historicas: true).first;
      expect(historial.single.estado, EstadoGuia.finalizada);
    });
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
