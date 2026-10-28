import 'package:carga_uy/data/repositories/repositorio_eventos.dart';
import 'package:carga_uy/data/repositories/repositorio_guias.dart';
import 'package:carga_uy/data/services/local/almacen_fotos_eventos.dart';
import 'package:carga_uy/data/services/local/app_database.dart';
import 'package:carga_uy/data/services/remote/api_client.dart';
import 'package:carga_uy/domain/models/enums_evento.dart';
import 'package:carga_uy/domain/use_cases/elegir_fotos.dart';
import 'package:carga_uy/ui/core/themes/app_theme.dart';
import 'package:carga_uy/ui/guias/widgets/pantalla_detalle_guia.dart';
import 'package:carga_uy/utils/reloj.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../testing/fakes.dart';
import '../testing/test_database.dart';

void main() {
  late (int, Object?) Function(RequestFalso) responder;
  late AppDatabase baseDeDatos;

  (int, Object?) sinRed(RequestFalso _) => throw DioException.connectionError(
    requestOptions: RequestOptions(),
    reason: 'sin red',
  );

  /// Guarda la guía (junto con [otras]) y abre su detalle; el vehículo (y
  /// los eventos) responden con [vehiculo]. Con [antes] se pueden preparar
  /// datos locales. Hoy es el 20/10/2026.
  Future<void> abrir(
    WidgetTester tester, {
    String estado = 'EN_CURSO',
    String fecha = '2026-10-20',
    List<Map<String, dynamic>> otras = const [],
    (int, Object?) Function(RequestFalso)? vehiculo,
    Future<void> Function(AppDatabase)? antes,
    ElegirFotos? elegirFotos,
  }) async {
    baseDeDatos = createTestDatabase();
    addTearDown(baseDeDatos.close);
    final api = ApiClient(
      dio: Dio(BaseOptions(baseUrl: 'https://api.test/api'))
        ..httpClientAdapter = AdaptadorHttpFalso((r) => responder(r)),
    );
    final container = ProviderContainer(
      overrides: [
        appDatabaseProvider.overrideWithValue(baseDeDatos),
        apiClientProvider.overrideWithValue(api),
        relojProvider.overrideWithValue(() => DateTime(2026, 10, 20, 9)),
        // Con sesión y sin enviar: el envío tiene sus propios tests.
        repositorioEventosProvider.overrideWithValue(
          RepositorioEventos(
            dao: baseDeDatos.eventosDao,
            api: api,
            fotos: AlmacenFotosEventos(
              directorioBase: () => throw UnimplementedError(),
            ),
            ubicacion: () async => null,
            ciActual: () => '12345678',
            alRegistrar: () {},
          ),
        ),
        elegirFotosProvider.overrideWithValue(
          elegirFotos ?? ElegirFotosFalso([]),
        ),
      ],
    );
    addTearDown(container.dispose);

    responder = (_) => (
      200,
      paginaJson([
        guiaJson(
          id: 'abcd1234-0000',
          estado: estado,
          fecha: fecha,
          origen: 'Puerto de Montevideo',
          destino: 'Planta Paysandú',
        ),
        ...otras,
      ]),
    );
    await tester.runAsync(
      () => container.read(repositorioGuiasProvider).refrescar(),
    );
    await tester.runAsync(() async => antes?.call(baseDeDatos));
    responder = vehiculo ?? sinRed;

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: AppTheme.light,
          home: const PantallaDetalleGuia(guiaId: 'abcd1234-0000'),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('muestra la guía y su vehículo', (tester) async {
    await abrir(
      tester,
      vehiculo: (r) =>
          r.ruta.endsWith('/ruta') ? (200, rutaJson()) : (200, vehiculoJson()),
    );

    expect(find.text('ABCD1234'), findsOneWidget);
    expect(find.text('En viaje'), findsOneWidget);
    expect(find.text('Puerto de Montevideo'), findsOneWidget);
    expect(find.text('Planta Paysandú'), findsOneWidget);
    expect(find.text('Carga general'), findsOneWidget);
    expect(find.text('15.000,5 kg'), findsOneWidget);
    expect(find.text('496,8 km'), findsOneWidget);
    expect(find.text('Ver ruta'), findsOneWidget);
    expect(find.text('Volvo FH'), findsOneWidget);
    expect(find.text('Matrícula SBC 4821'), findsOneWidget);
  });

  testWidgets('sin el vehículo en caché y sin conexión no está disponible', (
    tester,
  ) async {
    await abrir(tester);

    expect(find.text('Información no disponible'), findsOneWidget);
    expect(find.text('Reintentar'), findsOneWidget);
  });

  testWidgets('solo las guías en curso permiten registrar eventos', (
    tester,
  ) async {
    await abrir(tester, estado: 'PENDIENTE');

    expect(find.text('Registrar evento'), findsNothing);
    expect(find.text('Finalizar viaje'), findsNothing);
    expect(find.text('Iniciar viaje'), findsOneWidget);
  });

  testWidgets('iniciar el viaje sin enviarlo ya lo muestra en curso', (
    tester,
  ) async {
    await abrir(tester, estado: 'PENDIENTE');
    expect(find.text('Todavía no hay eventos registrados'), findsOneWidget);

    await tester.tap(find.text('Iniciar viaje'));
    await tester.pumpAndSettle();
    expect(find.text('¿Iniciar viaje?'), findsOneWidget);
    await tester.tap(find.text('Iniciar'));
    await tester.pumpAndSettle();

    expect(find.text('En viaje'), findsOneWidget);
    expect(find.text('Registrar evento'), findsOneWidget);
    expect(find.text('Inicio del viaje'), findsOneWidget);
    expect(find.text('Pendiente de envío'), findsOneWidget);
  });

  FilledButton botonIniciar(WidgetTester tester) => tester.widget<FilledButton>(
    find.ancestor(
      of: find.text('Iniciar viaje'),
      matching: find.byWidgetPredicate((w) => w is FilledButton),
    ),
  );

  testWidgets('con otro viaje en curso no se puede iniciar', (tester) async {
    await abrir(
      tester,
      estado: 'PENDIENTE',
      otras: [guiaJson(id: 'otra', estado: 'EN_CURSO')],
    );

    expect(botonIniciar(tester).onPressed, isNull);
    expect(
      find.text('Tiene otro viaje en curso. Finalícelo para iniciar este.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Iniciar viaje'));
    await tester.pumpAndSettle();
    expect(find.text('¿Iniciar viaje?'), findsNothing);
  });

  testWidgets('un inicio sin enviar en otra guía también lo impide', (
    tester,
  ) async {
    await abrir(
      tester,
      estado: 'PENDIENTE',
      otras: [guiaJson(id: 'otra')],
      antes: (db) => db.eventosDao.insertar(
        filaEvento('a', guiaId: 'otra', tipo: TipoEvento.inicio),
        [],
      ),
    );

    expect(botonIniciar(tester).onPressed, isNull);
  });

  testWidgets('al finalizar el otro viaje se habilita', (tester) async {
    await abrir(
      tester,
      estado: 'PENDIENTE',
      otras: [guiaJson(id: 'otra', estado: 'EN_CURSO')],
    );
    expect(botonIniciar(tester).onPressed, isNull);

    await tester.runAsync(
      () => baseDeDatos.eventosDao.insertar(
        filaEvento('f', guiaId: 'otra', tipo: TipoEvento.fin),
        [],
      ),
    );
    await tester.pumpAndSettle();

    expect(botonIniciar(tester).onPressed, isNotNull);
    expect(
      find.text('Tiene otro viaje en curso. Finalícelo para iniciar este.'),
      findsNothing,
    );
  });

  testWidgets('no se puede iniciar antes del día de salida', (tester) async {
    await abrir(tester, estado: 'PENDIENTE', fecha: '2026-10-21');

    expect(botonIniciar(tester).onPressed, isNull);
    expect(
      find.text('Podrá iniciar este viaje a partir del día de salida.'),
      findsOneWidget,
    );
  });

  testWidgets('se puede iniciar una guía con la fecha ya pasada', (
    tester,
  ) async {
    await abrir(tester, estado: 'PENDIENTE', fecha: '2026-10-18');

    expect(botonIniciar(tester).onPressed, isNotNull);
    await tester.tap(find.text('Iniciar viaje'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Iniciar'));
    await tester.pumpAndSettle();

    expect(find.text('En viaje'), findsOneWidget);
  });

  for (final estado in ['NO_REALIZADA', 'FINALIZADA']) {
    testWidgets('una guía $estado no se puede iniciar', (tester) async {
      await abrir(tester, estado: estado, fecha: '2026-10-18');

      expect(find.text('Iniciar viaje'), findsNothing);
      expect(find.text('Registrar evento'), findsNothing);
    });
  }

  testWidgets('registra una carga después de validar el peso', (tester) async {
    await abrir(tester);

    await tester.tap(find.text('Registrar evento'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Registrar'));
    await tester.pumpAndSettle();
    expect(find.text('Ingrese un peso mayor a 0.'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), '1200,5');
    await tester.tap(find.text('Registrar'));
    await tester.pumpAndSettle();

    expect(find.text('Guía ABCD1234'), findsNothing);
    expect(find.text('Evento registrado'), findsOneWidget);
    expect(find.text('Carga'), findsOneWidget);
    expect(find.text('1.200,5 kg'), findsOneWidget);
    expect(find.text('Pendiente de envío'), findsOneWidget);
  });

  testWidgets('un incidente pide descripción y admite hasta 5 fotos', (
    tester,
  ) async {
    final elegir = ElegirFotosFalso(['/no/existe/1.jpg', '/no/existe/2.jpg']);
    await abrir(tester, elegirFotos: elegir);

    await tester.tap(find.text('Registrar evento'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Carga'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Incidente').last);
    await tester.pumpAndSettle();

    expect(find.text('Fotos'), findsOneWidget);
    expect(find.text('Opcional'), findsOneWidget);
    await tester.tap(find.byTooltip('Agregar fotos'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Quitar foto 2'), findsOneWidget);

    await tester.tap(find.byTooltip('Quitar foto 1'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Quitar foto 2'), findsNothing);

    elegir.fotos = [for (var i = 0; i < 6; i++) '/no/existe/$i.jpg'];
    await tester.tap(find.byTooltip('Agregar fotos'));
    await tester.pumpAndSettle();
    expect(elegir.pedidos.last, 4);
    expect(find.byTooltip('Quitar foto 5'), findsOneWidget);
    expect(find.byTooltip('Agregar fotos'), findsNothing);

    await tester.ensureVisible(find.text('Registrar'));
    await tester.tap(find.text('Registrar'));
    await tester.pumpAndSettle();
    expect(find.text('Describa qué pasó.'), findsOneWidget);
  });

  testWidgets('un evento rechazado muestra el motivo y se puede descartar', (
    tester,
  ) async {
    await abrir(
      tester,
      antes: (db) async {
        await db.eventosDao.insertar(
          filaEvento('a', guiaId: 'abcd1234-0000'),
          [],
        );
        await db.eventosDao.marcarRechazado('a', 'VIAJE_FINALIZADO');
      },
    );

    await tester.ensureVisible(find.text('Descartar'));
    await tester.pumpAndSettle();
    expect(
      find.text('No se envió: el viaje ya estaba finalizado.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Descartar'));
    await tester.pumpAndSettle();

    expect(find.text('Descartar'), findsNothing);
    expect(find.text('Todavía no hay eventos registrados'), findsOneWidget);
  });

  testWidgets('la hoja de eventos cambia los campos según el tipo', (
    tester,
  ) async {
    await abrir(tester);

    await tester.tap(find.text('Registrar evento'));
    await tester.pumpAndSettle();
    expect(find.text('Guía ABCD1234'), findsOneWidget);
    expect(find.text('Kilogramos cargados'), findsOneWidget);
    expect(find.text('Peso total cargado en este punto.'), findsOneWidget);
    expect(find.text('Cancelar'), findsOneWidget);

    await tester.tap(find.text('Carga'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Descarga').last);
    await tester.pumpAndSettle();
    expect(find.text('Kilogramos descargados'), findsOneWidget);

    await tester.tap(find.text('Descarga'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Incidente').last);
    await tester.pumpAndSettle();
    expect(find.text('Descripción del incidente'), findsOneWidget);
    expect(find.text('Kilogramos descargados'), findsNothing);

    await tester.ensureVisible(find.text('Cancelar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(find.text('Guía ABCD1234'), findsNothing);
  });
}
