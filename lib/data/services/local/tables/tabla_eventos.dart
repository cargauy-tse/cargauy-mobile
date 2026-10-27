import 'package:drift/drift.dart';

import '../../../../domain/models/enums_evento.dart';

/// Eventos del viaje: los registrados en el dispositivo (la cola de envío) y
/// los que informó el backend. Sin FK a `Guias`: una guía puede dejar de
/// estar vigente con eventos todavía sin enviar.
@DataClassName('FilaEvento')
class Eventos extends Table {
  /// UUID generado por quien registró el evento; el backend lo respeta.
  TextColumn get id => text()();
  TextColumn get guiaId => text()();
  TextColumn get tipo => textEnum<TipoEvento>()();
  DateTimeColumn get timestamp => dateTime()();
  RealColumn get peso => real().nullable()();
  TextColumn get descripcion => text().nullable()();

  /// Dónde ocurrió, según el dispositivo; ambas `null` si no la tenía.
  RealColumn get latitud => real().nullable()();
  RealColumn get longitud => real().nullable()();

  /// Fotos según el backend; las locales están en `FotosEvento`.
  IntColumn get cantidadFotos => integer().withDefault(const Constant(0))();
  BoolColumn get autogenerado => boolean().nullable()();
  TextColumn get estadoEnvio => textEnum<EstadoEnvioEvento>()();

  /// `codigo` del error del backend, si lo rechazó.
  TextColumn get codigoRechazo => text().nullable()();

  /// Orden de registro local: los pendientes se envían en este orden y no
  /// por [timestamp], que depende del reloj del dispositivo.
  IntColumn get orden => integer()();
  IntColumn get intentos => integer().withDefault(const Constant(0))();

  /// Cédula del chofer dueño: al volver a iniciar sesión se conservan solo
  /// sus eventos.
  TextColumn get choferCi => text()();

  @override
  Set<Column> get primaryKey => {id};
}
