import 'package:carga_uy/data/repositories/repositorio_eventos.dart';
import 'package:carga_uy/data/services/local/almacen_fotos_eventos.dart';
import 'package:carga_uy/data/services/local/app_database.dart';
import 'package:carga_uy/data/services/remote/api_client.dart';
import 'package:carga_uy/domain/models/enums_evento.dart';
import 'package:carga_uy/domain/use_cases/elegir_fotos.dart';
import 'package:carga_uy/ui/guias/view_models/registrar_evento_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../testing/fakes.dart';
import '../testing/test_database.dart';

void main() {
  late AppDatabase db;
  late ProviderContainer container;
  late ElegirFotosFalso elegir;

  final provider = registrarEventoViewModelProvider('g1');

  setUp(() {
    db = createTestDatabase();
    elegir = ElegirFotosFalso(['/tmp/a.jpg', '/tmp/b.jpg']);
    container = ProviderContainer(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        repositorioEventosProvider.overrideWithValue(
          RepositorioEventos(
            dao: db.eventosDao,
            api: ApiClient(),
            // Sin fotos no se toca el disco.
            fotos: AlmacenFotosEventos(
              directorioBase: () => throw UnimplementedError(),
            ),
            ubicacion: () async => null,
            ciActual: () => '12345678',
            alRegistrar: () {},
          ),
        ),
        elegirFotosProvider.overrideWithValue(elegir),
      ],
    );
    container.listen(provider, (_, _) {});
  });
  tearDown(() async {
    container.dispose();
    await db.close();
  });

  test('pide a la galería solo las fotos que faltan para 5', () async {
    final viewModel = container.read(provider.notifier)
      ..cambiarTipo(TipoEvento.incidente);

    await viewModel.agregarFotos();
    await viewModel.agregarFotos();
    viewModel.quitarFoto(0);

    expect(elegir.pedidos, [5, 3]);
    expect(container.read(provider).fotos, [
      '/tmp/b.jpg',
      '/tmp/a.jpg',
      '/tmp/b.jpg',
    ]);
  });

  test('guarda solo los campos del tipo elegido', () async {
    final viewModel = container.read(provider.notifier)
      ..cambiarTipo(TipoEvento.incidente);
    await viewModel.agregarFotos();
    viewModel.cambiarTipo(TipoEvento.carga);

    expect(
      await viewModel.registrar(peso: 1200.5, descripcion: 'No va'),
      isTrue,
    );

    final fila = (await db.eventosDao.observarEventos('g1').first).single;
    expect(fila.evento.tipo, TipoEvento.carga);
    expect(fila.evento.peso, 1200.5);
    expect(fila.evento.descripcion, isNull);
    expect(fila.fotosLocales, 0);
    expect(container.read(provider).guardando, isFalse);
  });
}
