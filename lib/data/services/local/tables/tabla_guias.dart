import 'package:drift/drift.dart';

import '../../../../domain/models/enums_guia.dart';

/// Guías vigentes del chofer, tal como las informó el servidor. Las acciones
/// locales (eventos del viaje) nunca escriben acá: se guardan aparte y se
/// combinan al leer, para que un refresco no pise lo que falta sincronizar.
@DataClassName('FilaGuia')
class Guias extends Table {
  TextColumn get id => text()();
  TextColumn get empresaId => text()();
  TextColumn get rubroCliente => textEnum<Rubro>()();
  TextColumn get tipoCarga => textEnum<TipoCarga>()();
  RealColumn get pesoCarga => real()();

  /// `YYYY-MM-DD`: es un día de calendario, sin zona horaria. Como texto
  /// ordena igual que como fecha.
  TextColumn get fecha => text()();
  TextColumn get origen => text()();
  TextColumn get destino => text()();
  RealColumn get latitudOrigen => real()();
  RealColumn get longitudOrigen => real()();
  RealColumn get latitudDestino => real()();
  RealColumn get longitudDestino => real()();
  TextColumn get estado => textEnum<EstadoGuia>()();
  TextColumn get vehiculoId => text().nullable()();
  TextColumn get choferId => text().nullable()();
  DateTimeColumn get creado => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
