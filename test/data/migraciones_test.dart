import 'package:carga_uy/data/services/local/app_database.dart';
import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import '../testing/fakes.dart';

void main() {
  test(
    'de la versión 5 agrega la ubicación a los eventos existentes',
    () async {
      driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
      // Solo la tabla que toca la migración, como estaba en la versión 5.
      final db = AppDatabase(
        NativeDatabase.memory(
          setup: (raw) {
            raw.execute('''
            CREATE TABLE eventos (
              id TEXT NOT NULL PRIMARY KEY,
              guia_id TEXT NOT NULL,
              tipo TEXT NOT NULL,
              timestamp INTEGER NOT NULL,
              peso REAL,
              descripcion TEXT,
              cantidad_fotos INTEGER NOT NULL DEFAULT 0,
              autogenerado INTEGER,
              estado_envio TEXT NOT NULL,
              codigo_rechazo TEXT,
              orden INTEGER NOT NULL,
              intentos INTEGER NOT NULL DEFAULT 0,
              chofer_ci TEXT NOT NULL
            )
          ''');
            raw.execute(
              "INSERT INTO eventos (id, guia_id, tipo, timestamp, "
              "estado_envio, orden, chofer_ci) VALUES ('viejo', 'g1', "
              "'inicio', 0, 'pendiente', 1, '12345678')",
            );
            raw.userVersion = 5;
          },
        ),
      );
      addTearDown(db.close);

      await db
          .into(db.eventos)
          .insert(
            filaEvento('nuevo').copyWith(
              latitud: const Value(-34.9),
              longitud: const Value(-56.2),
            ),
          );

      final filas = {
        for (final f in await db.select(db.eventos).get()) f.id: f,
      };
      expect(filas['viejo']!.latitud, isNull);
      expect(
        (filas['nuevo']!.latitud, filas['nuevo']!.longitud),
        (-34.9, -56.2),
      );
    },
  );
}
