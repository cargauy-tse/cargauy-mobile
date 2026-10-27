// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $GuiasTable extends Guias with TableInfo<$GuiasTable, FilaGuia> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GuiasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _empresaIdMeta = const VerificationMeta(
    'empresaId',
  );
  @override
  late final GeneratedColumn<String> empresaId = GeneratedColumn<String>(
    'empresa_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Rubro, String> rubroCliente =
      GeneratedColumn<String>(
        'rubro_cliente',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Rubro>($GuiasTable.$converterrubroCliente);
  @override
  late final GeneratedColumnWithTypeConverter<TipoCarga, String> tipoCarga =
      GeneratedColumn<String>(
        'tipo_carga',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TipoCarga>($GuiasTable.$convertertipoCarga);
  static const VerificationMeta _pesoCargaMeta = const VerificationMeta(
    'pesoCarga',
  );
  @override
  late final GeneratedColumn<double> pesoCarga = GeneratedColumn<double>(
    'peso_carga',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<String> fecha = GeneratedColumn<String>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _origenMeta = const VerificationMeta('origen');
  @override
  late final GeneratedColumn<String> origen = GeneratedColumn<String>(
    'origen',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _destinoMeta = const VerificationMeta(
    'destino',
  );
  @override
  late final GeneratedColumn<String> destino = GeneratedColumn<String>(
    'destino',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latitudOrigenMeta = const VerificationMeta(
    'latitudOrigen',
  );
  @override
  late final GeneratedColumn<double> latitudOrigen = GeneratedColumn<double>(
    'latitud_origen',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _longitudOrigenMeta = const VerificationMeta(
    'longitudOrigen',
  );
  @override
  late final GeneratedColumn<double> longitudOrigen = GeneratedColumn<double>(
    'longitud_origen',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latitudDestinoMeta = const VerificationMeta(
    'latitudDestino',
  );
  @override
  late final GeneratedColumn<double> latitudDestino = GeneratedColumn<double>(
    'latitud_destino',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _longitudDestinoMeta = const VerificationMeta(
    'longitudDestino',
  );
  @override
  late final GeneratedColumn<double> longitudDestino = GeneratedColumn<double>(
    'longitud_destino',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<EstadoGuia, String> estado =
      GeneratedColumn<String>(
        'estado',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<EstadoGuia>($GuiasTable.$converterestado);
  static const VerificationMeta _vehiculoIdMeta = const VerificationMeta(
    'vehiculoId',
  );
  @override
  late final GeneratedColumn<String> vehiculoId = GeneratedColumn<String>(
    'vehiculo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _choferIdMeta = const VerificationMeta(
    'choferId',
  );
  @override
  late final GeneratedColumn<String> choferId = GeneratedColumn<String>(
    'chofer_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _creadoMeta = const VerificationMeta('creado');
  @override
  late final GeneratedColumn<DateTime> creado = GeneratedColumn<DateTime>(
    'creado',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    empresaId,
    rubroCliente,
    tipoCarga,
    pesoCarga,
    fecha,
    origen,
    destino,
    latitudOrigen,
    longitudOrigen,
    latitudDestino,
    longitudDestino,
    estado,
    vehiculoId,
    choferId,
    creado,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'guias';
  @override
  VerificationContext validateIntegrity(
    Insertable<FilaGuia> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('empresa_id')) {
      context.handle(
        _empresaIdMeta,
        empresaId.isAcceptableOrUnknown(data['empresa_id']!, _empresaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_empresaIdMeta);
    }
    if (data.containsKey('peso_carga')) {
      context.handle(
        _pesoCargaMeta,
        pesoCarga.isAcceptableOrUnknown(data['peso_carga']!, _pesoCargaMeta),
      );
    } else if (isInserting) {
      context.missing(_pesoCargaMeta);
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    if (data.containsKey('origen')) {
      context.handle(
        _origenMeta,
        origen.isAcceptableOrUnknown(data['origen']!, _origenMeta),
      );
    } else if (isInserting) {
      context.missing(_origenMeta);
    }
    if (data.containsKey('destino')) {
      context.handle(
        _destinoMeta,
        destino.isAcceptableOrUnknown(data['destino']!, _destinoMeta),
      );
    } else if (isInserting) {
      context.missing(_destinoMeta);
    }
    if (data.containsKey('latitud_origen')) {
      context.handle(
        _latitudOrigenMeta,
        latitudOrigen.isAcceptableOrUnknown(
          data['latitud_origen']!,
          _latitudOrigenMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_latitudOrigenMeta);
    }
    if (data.containsKey('longitud_origen')) {
      context.handle(
        _longitudOrigenMeta,
        longitudOrigen.isAcceptableOrUnknown(
          data['longitud_origen']!,
          _longitudOrigenMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_longitudOrigenMeta);
    }
    if (data.containsKey('latitud_destino')) {
      context.handle(
        _latitudDestinoMeta,
        latitudDestino.isAcceptableOrUnknown(
          data['latitud_destino']!,
          _latitudDestinoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_latitudDestinoMeta);
    }
    if (data.containsKey('longitud_destino')) {
      context.handle(
        _longitudDestinoMeta,
        longitudDestino.isAcceptableOrUnknown(
          data['longitud_destino']!,
          _longitudDestinoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_longitudDestinoMeta);
    }
    if (data.containsKey('vehiculo_id')) {
      context.handle(
        _vehiculoIdMeta,
        vehiculoId.isAcceptableOrUnknown(data['vehiculo_id']!, _vehiculoIdMeta),
      );
    }
    if (data.containsKey('chofer_id')) {
      context.handle(
        _choferIdMeta,
        choferId.isAcceptableOrUnknown(data['chofer_id']!, _choferIdMeta),
      );
    }
    if (data.containsKey('creado')) {
      context.handle(
        _creadoMeta,
        creado.isAcceptableOrUnknown(data['creado']!, _creadoMeta),
      );
    } else if (isInserting) {
      context.missing(_creadoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FilaGuia map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FilaGuia(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      empresaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}empresa_id'],
      )!,
      rubroCliente: $GuiasTable.$converterrubroCliente.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}rubro_cliente'],
        )!,
      ),
      tipoCarga: $GuiasTable.$convertertipoCarga.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tipo_carga'],
        )!,
      ),
      pesoCarga: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peso_carga'],
      )!,
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fecha'],
      )!,
      origen: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origen'],
      )!,
      destino: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}destino'],
      )!,
      latitudOrigen: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitud_origen'],
      )!,
      longitudOrigen: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitud_origen'],
      )!,
      latitudDestino: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitud_destino'],
      )!,
      longitudDestino: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitud_destino'],
      )!,
      estado: $GuiasTable.$converterestado.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}estado'],
        )!,
      ),
      vehiculoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehiculo_id'],
      ),
      choferId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chofer_id'],
      ),
      creado: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado'],
      )!,
    );
  }

  @override
  $GuiasTable createAlias(String alias) {
    return $GuiasTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<Rubro, String, String> $converterrubroCliente =
      const EnumNameConverter<Rubro>(Rubro.values);
  static JsonTypeConverter2<TipoCarga, String, String> $convertertipoCarga =
      const EnumNameConverter<TipoCarga>(TipoCarga.values);
  static JsonTypeConverter2<EstadoGuia, String, String> $converterestado =
      const EnumNameConverter<EstadoGuia>(EstadoGuia.values);
}

class FilaGuia extends DataClass implements Insertable<FilaGuia> {
  final String id;
  final String empresaId;
  final Rubro rubroCliente;
  final TipoCarga tipoCarga;
  final double pesoCarga;

  /// `YYYY-MM-DD`: es un día de calendario, sin zona horaria. Como texto
  /// ordena igual que como fecha.
  final String fecha;
  final String origen;
  final String destino;
  final double latitudOrigen;
  final double longitudOrigen;
  final double latitudDestino;
  final double longitudDestino;
  final EstadoGuia estado;
  final String? vehiculoId;
  final String? choferId;
  final DateTime creado;
  const FilaGuia({
    required this.id,
    required this.empresaId,
    required this.rubroCliente,
    required this.tipoCarga,
    required this.pesoCarga,
    required this.fecha,
    required this.origen,
    required this.destino,
    required this.latitudOrigen,
    required this.longitudOrigen,
    required this.latitudDestino,
    required this.longitudDestino,
    required this.estado,
    this.vehiculoId,
    this.choferId,
    required this.creado,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['empresa_id'] = Variable<String>(empresaId);
    {
      map['rubro_cliente'] = Variable<String>(
        $GuiasTable.$converterrubroCliente.toSql(rubroCliente),
      );
    }
    {
      map['tipo_carga'] = Variable<String>(
        $GuiasTable.$convertertipoCarga.toSql(tipoCarga),
      );
    }
    map['peso_carga'] = Variable<double>(pesoCarga);
    map['fecha'] = Variable<String>(fecha);
    map['origen'] = Variable<String>(origen);
    map['destino'] = Variable<String>(destino);
    map['latitud_origen'] = Variable<double>(latitudOrigen);
    map['longitud_origen'] = Variable<double>(longitudOrigen);
    map['latitud_destino'] = Variable<double>(latitudDestino);
    map['longitud_destino'] = Variable<double>(longitudDestino);
    {
      map['estado'] = Variable<String>(
        $GuiasTable.$converterestado.toSql(estado),
      );
    }
    if (!nullToAbsent || vehiculoId != null) {
      map['vehiculo_id'] = Variable<String>(vehiculoId);
    }
    if (!nullToAbsent || choferId != null) {
      map['chofer_id'] = Variable<String>(choferId);
    }
    map['creado'] = Variable<DateTime>(creado);
    return map;
  }

  GuiasCompanion toCompanion(bool nullToAbsent) {
    return GuiasCompanion(
      id: Value(id),
      empresaId: Value(empresaId),
      rubroCliente: Value(rubroCliente),
      tipoCarga: Value(tipoCarga),
      pesoCarga: Value(pesoCarga),
      fecha: Value(fecha),
      origen: Value(origen),
      destino: Value(destino),
      latitudOrigen: Value(latitudOrigen),
      longitudOrigen: Value(longitudOrigen),
      latitudDestino: Value(latitudDestino),
      longitudDestino: Value(longitudDestino),
      estado: Value(estado),
      vehiculoId: vehiculoId == null && nullToAbsent
          ? const Value.absent()
          : Value(vehiculoId),
      choferId: choferId == null && nullToAbsent
          ? const Value.absent()
          : Value(choferId),
      creado: Value(creado),
    );
  }

  factory FilaGuia.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FilaGuia(
      id: serializer.fromJson<String>(json['id']),
      empresaId: serializer.fromJson<String>(json['empresaId']),
      rubroCliente: $GuiasTable.$converterrubroCliente.fromJson(
        serializer.fromJson<String>(json['rubroCliente']),
      ),
      tipoCarga: $GuiasTable.$convertertipoCarga.fromJson(
        serializer.fromJson<String>(json['tipoCarga']),
      ),
      pesoCarga: serializer.fromJson<double>(json['pesoCarga']),
      fecha: serializer.fromJson<String>(json['fecha']),
      origen: serializer.fromJson<String>(json['origen']),
      destino: serializer.fromJson<String>(json['destino']),
      latitudOrigen: serializer.fromJson<double>(json['latitudOrigen']),
      longitudOrigen: serializer.fromJson<double>(json['longitudOrigen']),
      latitudDestino: serializer.fromJson<double>(json['latitudDestino']),
      longitudDestino: serializer.fromJson<double>(json['longitudDestino']),
      estado: $GuiasTable.$converterestado.fromJson(
        serializer.fromJson<String>(json['estado']),
      ),
      vehiculoId: serializer.fromJson<String?>(json['vehiculoId']),
      choferId: serializer.fromJson<String?>(json['choferId']),
      creado: serializer.fromJson<DateTime>(json['creado']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'empresaId': serializer.toJson<String>(empresaId),
      'rubroCliente': serializer.toJson<String>(
        $GuiasTable.$converterrubroCliente.toJson(rubroCliente),
      ),
      'tipoCarga': serializer.toJson<String>(
        $GuiasTable.$convertertipoCarga.toJson(tipoCarga),
      ),
      'pesoCarga': serializer.toJson<double>(pesoCarga),
      'fecha': serializer.toJson<String>(fecha),
      'origen': serializer.toJson<String>(origen),
      'destino': serializer.toJson<String>(destino),
      'latitudOrigen': serializer.toJson<double>(latitudOrigen),
      'longitudOrigen': serializer.toJson<double>(longitudOrigen),
      'latitudDestino': serializer.toJson<double>(latitudDestino),
      'longitudDestino': serializer.toJson<double>(longitudDestino),
      'estado': serializer.toJson<String>(
        $GuiasTable.$converterestado.toJson(estado),
      ),
      'vehiculoId': serializer.toJson<String?>(vehiculoId),
      'choferId': serializer.toJson<String?>(choferId),
      'creado': serializer.toJson<DateTime>(creado),
    };
  }

  FilaGuia copyWith({
    String? id,
    String? empresaId,
    Rubro? rubroCliente,
    TipoCarga? tipoCarga,
    double? pesoCarga,
    String? fecha,
    String? origen,
    String? destino,
    double? latitudOrigen,
    double? longitudOrigen,
    double? latitudDestino,
    double? longitudDestino,
    EstadoGuia? estado,
    Value<String?> vehiculoId = const Value.absent(),
    Value<String?> choferId = const Value.absent(),
    DateTime? creado,
  }) => FilaGuia(
    id: id ?? this.id,
    empresaId: empresaId ?? this.empresaId,
    rubroCliente: rubroCliente ?? this.rubroCliente,
    tipoCarga: tipoCarga ?? this.tipoCarga,
    pesoCarga: pesoCarga ?? this.pesoCarga,
    fecha: fecha ?? this.fecha,
    origen: origen ?? this.origen,
    destino: destino ?? this.destino,
    latitudOrigen: latitudOrigen ?? this.latitudOrigen,
    longitudOrigen: longitudOrigen ?? this.longitudOrigen,
    latitudDestino: latitudDestino ?? this.latitudDestino,
    longitudDestino: longitudDestino ?? this.longitudDestino,
    estado: estado ?? this.estado,
    vehiculoId: vehiculoId.present ? vehiculoId.value : this.vehiculoId,
    choferId: choferId.present ? choferId.value : this.choferId,
    creado: creado ?? this.creado,
  );
  FilaGuia copyWithCompanion(GuiasCompanion data) {
    return FilaGuia(
      id: data.id.present ? data.id.value : this.id,
      empresaId: data.empresaId.present ? data.empresaId.value : this.empresaId,
      rubroCliente: data.rubroCliente.present
          ? data.rubroCliente.value
          : this.rubroCliente,
      tipoCarga: data.tipoCarga.present ? data.tipoCarga.value : this.tipoCarga,
      pesoCarga: data.pesoCarga.present ? data.pesoCarga.value : this.pesoCarga,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
      origen: data.origen.present ? data.origen.value : this.origen,
      destino: data.destino.present ? data.destino.value : this.destino,
      latitudOrigen: data.latitudOrigen.present
          ? data.latitudOrigen.value
          : this.latitudOrigen,
      longitudOrigen: data.longitudOrigen.present
          ? data.longitudOrigen.value
          : this.longitudOrigen,
      latitudDestino: data.latitudDestino.present
          ? data.latitudDestino.value
          : this.latitudDestino,
      longitudDestino: data.longitudDestino.present
          ? data.longitudDestino.value
          : this.longitudDestino,
      estado: data.estado.present ? data.estado.value : this.estado,
      vehiculoId: data.vehiculoId.present
          ? data.vehiculoId.value
          : this.vehiculoId,
      choferId: data.choferId.present ? data.choferId.value : this.choferId,
      creado: data.creado.present ? data.creado.value : this.creado,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FilaGuia(')
          ..write('id: $id, ')
          ..write('empresaId: $empresaId, ')
          ..write('rubroCliente: $rubroCliente, ')
          ..write('tipoCarga: $tipoCarga, ')
          ..write('pesoCarga: $pesoCarga, ')
          ..write('fecha: $fecha, ')
          ..write('origen: $origen, ')
          ..write('destino: $destino, ')
          ..write('latitudOrigen: $latitudOrigen, ')
          ..write('longitudOrigen: $longitudOrigen, ')
          ..write('latitudDestino: $latitudDestino, ')
          ..write('longitudDestino: $longitudDestino, ')
          ..write('estado: $estado, ')
          ..write('vehiculoId: $vehiculoId, ')
          ..write('choferId: $choferId, ')
          ..write('creado: $creado')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    empresaId,
    rubroCliente,
    tipoCarga,
    pesoCarga,
    fecha,
    origen,
    destino,
    latitudOrigen,
    longitudOrigen,
    latitudDestino,
    longitudDestino,
    estado,
    vehiculoId,
    choferId,
    creado,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FilaGuia &&
          other.id == this.id &&
          other.empresaId == this.empresaId &&
          other.rubroCliente == this.rubroCliente &&
          other.tipoCarga == this.tipoCarga &&
          other.pesoCarga == this.pesoCarga &&
          other.fecha == this.fecha &&
          other.origen == this.origen &&
          other.destino == this.destino &&
          other.latitudOrigen == this.latitudOrigen &&
          other.longitudOrigen == this.longitudOrigen &&
          other.latitudDestino == this.latitudDestino &&
          other.longitudDestino == this.longitudDestino &&
          other.estado == this.estado &&
          other.vehiculoId == this.vehiculoId &&
          other.choferId == this.choferId &&
          other.creado == this.creado);
}

class GuiasCompanion extends UpdateCompanion<FilaGuia> {
  final Value<String> id;
  final Value<String> empresaId;
  final Value<Rubro> rubroCliente;
  final Value<TipoCarga> tipoCarga;
  final Value<double> pesoCarga;
  final Value<String> fecha;
  final Value<String> origen;
  final Value<String> destino;
  final Value<double> latitudOrigen;
  final Value<double> longitudOrigen;
  final Value<double> latitudDestino;
  final Value<double> longitudDestino;
  final Value<EstadoGuia> estado;
  final Value<String?> vehiculoId;
  final Value<String?> choferId;
  final Value<DateTime> creado;
  final Value<int> rowid;
  const GuiasCompanion({
    this.id = const Value.absent(),
    this.empresaId = const Value.absent(),
    this.rubroCliente = const Value.absent(),
    this.tipoCarga = const Value.absent(),
    this.pesoCarga = const Value.absent(),
    this.fecha = const Value.absent(),
    this.origen = const Value.absent(),
    this.destino = const Value.absent(),
    this.latitudOrigen = const Value.absent(),
    this.longitudOrigen = const Value.absent(),
    this.latitudDestino = const Value.absent(),
    this.longitudDestino = const Value.absent(),
    this.estado = const Value.absent(),
    this.vehiculoId = const Value.absent(),
    this.choferId = const Value.absent(),
    this.creado = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GuiasCompanion.insert({
    required String id,
    required String empresaId,
    required Rubro rubroCliente,
    required TipoCarga tipoCarga,
    required double pesoCarga,
    required String fecha,
    required String origen,
    required String destino,
    required double latitudOrigen,
    required double longitudOrigen,
    required double latitudDestino,
    required double longitudDestino,
    required EstadoGuia estado,
    this.vehiculoId = const Value.absent(),
    this.choferId = const Value.absent(),
    required DateTime creado,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       empresaId = Value(empresaId),
       rubroCliente = Value(rubroCliente),
       tipoCarga = Value(tipoCarga),
       pesoCarga = Value(pesoCarga),
       fecha = Value(fecha),
       origen = Value(origen),
       destino = Value(destino),
       latitudOrigen = Value(latitudOrigen),
       longitudOrigen = Value(longitudOrigen),
       latitudDestino = Value(latitudDestino),
       longitudDestino = Value(longitudDestino),
       estado = Value(estado),
       creado = Value(creado);
  static Insertable<FilaGuia> custom({
    Expression<String>? id,
    Expression<String>? empresaId,
    Expression<String>? rubroCliente,
    Expression<String>? tipoCarga,
    Expression<double>? pesoCarga,
    Expression<String>? fecha,
    Expression<String>? origen,
    Expression<String>? destino,
    Expression<double>? latitudOrigen,
    Expression<double>? longitudOrigen,
    Expression<double>? latitudDestino,
    Expression<double>? longitudDestino,
    Expression<String>? estado,
    Expression<String>? vehiculoId,
    Expression<String>? choferId,
    Expression<DateTime>? creado,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (empresaId != null) 'empresa_id': empresaId,
      if (rubroCliente != null) 'rubro_cliente': rubroCliente,
      if (tipoCarga != null) 'tipo_carga': tipoCarga,
      if (pesoCarga != null) 'peso_carga': pesoCarga,
      if (fecha != null) 'fecha': fecha,
      if (origen != null) 'origen': origen,
      if (destino != null) 'destino': destino,
      if (latitudOrigen != null) 'latitud_origen': latitudOrigen,
      if (longitudOrigen != null) 'longitud_origen': longitudOrigen,
      if (latitudDestino != null) 'latitud_destino': latitudDestino,
      if (longitudDestino != null) 'longitud_destino': longitudDestino,
      if (estado != null) 'estado': estado,
      if (vehiculoId != null) 'vehiculo_id': vehiculoId,
      if (choferId != null) 'chofer_id': choferId,
      if (creado != null) 'creado': creado,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GuiasCompanion copyWith({
    Value<String>? id,
    Value<String>? empresaId,
    Value<Rubro>? rubroCliente,
    Value<TipoCarga>? tipoCarga,
    Value<double>? pesoCarga,
    Value<String>? fecha,
    Value<String>? origen,
    Value<String>? destino,
    Value<double>? latitudOrigen,
    Value<double>? longitudOrigen,
    Value<double>? latitudDestino,
    Value<double>? longitudDestino,
    Value<EstadoGuia>? estado,
    Value<String?>? vehiculoId,
    Value<String?>? choferId,
    Value<DateTime>? creado,
    Value<int>? rowid,
  }) {
    return GuiasCompanion(
      id: id ?? this.id,
      empresaId: empresaId ?? this.empresaId,
      rubroCliente: rubroCliente ?? this.rubroCliente,
      tipoCarga: tipoCarga ?? this.tipoCarga,
      pesoCarga: pesoCarga ?? this.pesoCarga,
      fecha: fecha ?? this.fecha,
      origen: origen ?? this.origen,
      destino: destino ?? this.destino,
      latitudOrigen: latitudOrigen ?? this.latitudOrigen,
      longitudOrigen: longitudOrigen ?? this.longitudOrigen,
      latitudDestino: latitudDestino ?? this.latitudDestino,
      longitudDestino: longitudDestino ?? this.longitudDestino,
      estado: estado ?? this.estado,
      vehiculoId: vehiculoId ?? this.vehiculoId,
      choferId: choferId ?? this.choferId,
      creado: creado ?? this.creado,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (empresaId.present) {
      map['empresa_id'] = Variable<String>(empresaId.value);
    }
    if (rubroCliente.present) {
      map['rubro_cliente'] = Variable<String>(
        $GuiasTable.$converterrubroCliente.toSql(rubroCliente.value),
      );
    }
    if (tipoCarga.present) {
      map['tipo_carga'] = Variable<String>(
        $GuiasTable.$convertertipoCarga.toSql(tipoCarga.value),
      );
    }
    if (pesoCarga.present) {
      map['peso_carga'] = Variable<double>(pesoCarga.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<String>(fecha.value);
    }
    if (origen.present) {
      map['origen'] = Variable<String>(origen.value);
    }
    if (destino.present) {
      map['destino'] = Variable<String>(destino.value);
    }
    if (latitudOrigen.present) {
      map['latitud_origen'] = Variable<double>(latitudOrigen.value);
    }
    if (longitudOrigen.present) {
      map['longitud_origen'] = Variable<double>(longitudOrigen.value);
    }
    if (latitudDestino.present) {
      map['latitud_destino'] = Variable<double>(latitudDestino.value);
    }
    if (longitudDestino.present) {
      map['longitud_destino'] = Variable<double>(longitudDestino.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(
        $GuiasTable.$converterestado.toSql(estado.value),
      );
    }
    if (vehiculoId.present) {
      map['vehiculo_id'] = Variable<String>(vehiculoId.value);
    }
    if (choferId.present) {
      map['chofer_id'] = Variable<String>(choferId.value);
    }
    if (creado.present) {
      map['creado'] = Variable<DateTime>(creado.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GuiasCompanion(')
          ..write('id: $id, ')
          ..write('empresaId: $empresaId, ')
          ..write('rubroCliente: $rubroCliente, ')
          ..write('tipoCarga: $tipoCarga, ')
          ..write('pesoCarga: $pesoCarga, ')
          ..write('fecha: $fecha, ')
          ..write('origen: $origen, ')
          ..write('destino: $destino, ')
          ..write('latitudOrigen: $latitudOrigen, ')
          ..write('longitudOrigen: $longitudOrigen, ')
          ..write('latitudDestino: $latitudDestino, ')
          ..write('longitudDestino: $longitudDestino, ')
          ..write('estado: $estado, ')
          ..write('vehiculoId: $vehiculoId, ')
          ..write('choferId: $choferId, ')
          ..write('creado: $creado, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EmpresasTable extends Empresas
    with TableInfo<$EmpresasTable, FilaEmpresa> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EmpresasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _numeroMeta = const VerificationMeta('numero');
  @override
  late final GeneratedColumn<String> numero = GeneratedColumn<String>(
    'numero',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Rubro, String> rubro =
      GeneratedColumn<String>(
        'rubro',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Rubro>($EmpresasTable.$converterrubro);
  @override
  List<GeneratedColumn> get $columns => [id, nombre, numero, rubro];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'empresas';
  @override
  VerificationContext validateIntegrity(
    Insertable<FilaEmpresa> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('numero')) {
      context.handle(
        _numeroMeta,
        numero.isAcceptableOrUnknown(data['numero']!, _numeroMeta),
      );
    } else if (isInserting) {
      context.missing(_numeroMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FilaEmpresa map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FilaEmpresa(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      numero: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}numero'],
      )!,
      rubro: $EmpresasTable.$converterrubro.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}rubro'],
        )!,
      ),
    );
  }

  @override
  $EmpresasTable createAlias(String alias) {
    return $EmpresasTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<Rubro, String, String> $converterrubro =
      const EnumNameConverter<Rubro>(Rubro.values);
}

class FilaEmpresa extends DataClass implements Insertable<FilaEmpresa> {
  final String id;
  final String nombre;
  final String numero;
  final Rubro rubro;
  const FilaEmpresa({
    required this.id,
    required this.nombre,
    required this.numero,
    required this.rubro,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['nombre'] = Variable<String>(nombre);
    map['numero'] = Variable<String>(numero);
    {
      map['rubro'] = Variable<String>(
        $EmpresasTable.$converterrubro.toSql(rubro),
      );
    }
    return map;
  }

  EmpresasCompanion toCompanion(bool nullToAbsent) {
    return EmpresasCompanion(
      id: Value(id),
      nombre: Value(nombre),
      numero: Value(numero),
      rubro: Value(rubro),
    );
  }

  factory FilaEmpresa.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FilaEmpresa(
      id: serializer.fromJson<String>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      numero: serializer.fromJson<String>(json['numero']),
      rubro: $EmpresasTable.$converterrubro.fromJson(
        serializer.fromJson<String>(json['rubro']),
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nombre': serializer.toJson<String>(nombre),
      'numero': serializer.toJson<String>(numero),
      'rubro': serializer.toJson<String>(
        $EmpresasTable.$converterrubro.toJson(rubro),
      ),
    };
  }

  FilaEmpresa copyWith({
    String? id,
    String? nombre,
    String? numero,
    Rubro? rubro,
  }) => FilaEmpresa(
    id: id ?? this.id,
    nombre: nombre ?? this.nombre,
    numero: numero ?? this.numero,
    rubro: rubro ?? this.rubro,
  );
  FilaEmpresa copyWithCompanion(EmpresasCompanion data) {
    return FilaEmpresa(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      numero: data.numero.present ? data.numero.value : this.numero,
      rubro: data.rubro.present ? data.rubro.value : this.rubro,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FilaEmpresa(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('numero: $numero, ')
          ..write('rubro: $rubro')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nombre, numero, rubro);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FilaEmpresa &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.numero == this.numero &&
          other.rubro == this.rubro);
}

class EmpresasCompanion extends UpdateCompanion<FilaEmpresa> {
  final Value<String> id;
  final Value<String> nombre;
  final Value<String> numero;
  final Value<Rubro> rubro;
  final Value<int> rowid;
  const EmpresasCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.numero = const Value.absent(),
    this.rubro = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EmpresasCompanion.insert({
    required String id,
    required String nombre,
    required String numero,
    required Rubro rubro,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nombre = Value(nombre),
       numero = Value(numero),
       rubro = Value(rubro);
  static Insertable<FilaEmpresa> custom({
    Expression<String>? id,
    Expression<String>? nombre,
    Expression<String>? numero,
    Expression<String>? rubro,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (numero != null) 'numero': numero,
      if (rubro != null) 'rubro': rubro,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EmpresasCompanion copyWith({
    Value<String>? id,
    Value<String>? nombre,
    Value<String>? numero,
    Value<Rubro>? rubro,
    Value<int>? rowid,
  }) {
    return EmpresasCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      numero: numero ?? this.numero,
      rubro: rubro ?? this.rubro,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (numero.present) {
      map['numero'] = Variable<String>(numero.value);
    }
    if (rubro.present) {
      map['rubro'] = Variable<String>(
        $EmpresasTable.$converterrubro.toSql(rubro.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EmpresasCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('numero: $numero, ')
          ..write('rubro: $rubro, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SincronizacionesTable extends Sincronizaciones
    with TableInfo<$SincronizacionesTable, FilaSincronizacion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SincronizacionesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _recursoMeta = const VerificationMeta(
    'recurso',
  );
  @override
  late final GeneratedColumn<String> recurso = GeneratedColumn<String>(
    'recurso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ultimaEnMeta = const VerificationMeta(
    'ultimaEn',
  );
  @override
  late final GeneratedColumn<DateTime> ultimaEn = GeneratedColumn<DateTime>(
    'ultima_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [recurso, ultimaEn];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sincronizaciones';
  @override
  VerificationContext validateIntegrity(
    Insertable<FilaSincronizacion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('recurso')) {
      context.handle(
        _recursoMeta,
        recurso.isAcceptableOrUnknown(data['recurso']!, _recursoMeta),
      );
    } else if (isInserting) {
      context.missing(_recursoMeta);
    }
    if (data.containsKey('ultima_en')) {
      context.handle(
        _ultimaEnMeta,
        ultimaEn.isAcceptableOrUnknown(data['ultima_en']!, _ultimaEnMeta),
      );
    } else if (isInserting) {
      context.missing(_ultimaEnMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {recurso};
  @override
  FilaSincronizacion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FilaSincronizacion(
      recurso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recurso'],
      )!,
      ultimaEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ultima_en'],
      )!,
    );
  }

  @override
  $SincronizacionesTable createAlias(String alias) {
    return $SincronizacionesTable(attachedDatabase, alias);
  }
}

class FilaSincronizacion extends DataClass
    implements Insertable<FilaSincronizacion> {
  final String recurso;
  final DateTime ultimaEn;
  const FilaSincronizacion({required this.recurso, required this.ultimaEn});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['recurso'] = Variable<String>(recurso);
    map['ultima_en'] = Variable<DateTime>(ultimaEn);
    return map;
  }

  SincronizacionesCompanion toCompanion(bool nullToAbsent) {
    return SincronizacionesCompanion(
      recurso: Value(recurso),
      ultimaEn: Value(ultimaEn),
    );
  }

  factory FilaSincronizacion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FilaSincronizacion(
      recurso: serializer.fromJson<String>(json['recurso']),
      ultimaEn: serializer.fromJson<DateTime>(json['ultimaEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'recurso': serializer.toJson<String>(recurso),
      'ultimaEn': serializer.toJson<DateTime>(ultimaEn),
    };
  }

  FilaSincronizacion copyWith({String? recurso, DateTime? ultimaEn}) =>
      FilaSincronizacion(
        recurso: recurso ?? this.recurso,
        ultimaEn: ultimaEn ?? this.ultimaEn,
      );
  FilaSincronizacion copyWithCompanion(SincronizacionesCompanion data) {
    return FilaSincronizacion(
      recurso: data.recurso.present ? data.recurso.value : this.recurso,
      ultimaEn: data.ultimaEn.present ? data.ultimaEn.value : this.ultimaEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FilaSincronizacion(')
          ..write('recurso: $recurso, ')
          ..write('ultimaEn: $ultimaEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(recurso, ultimaEn);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FilaSincronizacion &&
          other.recurso == this.recurso &&
          other.ultimaEn == this.ultimaEn);
}

class SincronizacionesCompanion extends UpdateCompanion<FilaSincronizacion> {
  final Value<String> recurso;
  final Value<DateTime> ultimaEn;
  final Value<int> rowid;
  const SincronizacionesCompanion({
    this.recurso = const Value.absent(),
    this.ultimaEn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SincronizacionesCompanion.insert({
    required String recurso,
    required DateTime ultimaEn,
    this.rowid = const Value.absent(),
  }) : recurso = Value(recurso),
       ultimaEn = Value(ultimaEn);
  static Insertable<FilaSincronizacion> custom({
    Expression<String>? recurso,
    Expression<DateTime>? ultimaEn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (recurso != null) 'recurso': recurso,
      if (ultimaEn != null) 'ultima_en': ultimaEn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SincronizacionesCompanion copyWith({
    Value<String>? recurso,
    Value<DateTime>? ultimaEn,
    Value<int>? rowid,
  }) {
    return SincronizacionesCompanion(
      recurso: recurso ?? this.recurso,
      ultimaEn: ultimaEn ?? this.ultimaEn,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (recurso.present) {
      map['recurso'] = Variable<String>(recurso.value);
    }
    if (ultimaEn.present) {
      map['ultima_en'] = Variable<DateTime>(ultimaEn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SincronizacionesCompanion(')
          ..write('recurso: $recurso, ')
          ..write('ultimaEn: $ultimaEn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VehiculosTable extends Vehiculos
    with TableInfo<$VehiculosTable, FilaVehiculo> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VehiculosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _matriculaMeta = const VerificationMeta(
    'matricula',
  );
  @override
  late final GeneratedColumn<String> matricula = GeneratedColumn<String>(
    'matricula',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _marcaMeta = const VerificationMeta('marca');
  @override
  late final GeneratedColumn<String> marca = GeneratedColumn<String>(
    'marca',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modeloMeta = const VerificationMeta('modelo');
  @override
  late final GeneratedColumn<String> modelo = GeneratedColumn<String>(
    'modelo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pesoMeta = const VerificationMeta('peso');
  @override
  late final GeneratedColumn<double> peso = GeneratedColumn<double>(
    'peso',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _capacidadMeta = const VerificationMeta(
    'capacidad',
  );
  @override
  late final GeneratedColumn<double> capacidad = GeneratedColumn<double>(
    'capacidad',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _empresaIdMeta = const VerificationMeta(
    'empresaId',
  );
  @override
  late final GeneratedColumn<String> empresaId = GeneratedColumn<String>(
    'empresa_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    matricula,
    marca,
    modelo,
    peso,
    capacidad,
    empresaId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vehiculos';
  @override
  VerificationContext validateIntegrity(
    Insertable<FilaVehiculo> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('matricula')) {
      context.handle(
        _matriculaMeta,
        matricula.isAcceptableOrUnknown(data['matricula']!, _matriculaMeta),
      );
    } else if (isInserting) {
      context.missing(_matriculaMeta);
    }
    if (data.containsKey('marca')) {
      context.handle(
        _marcaMeta,
        marca.isAcceptableOrUnknown(data['marca']!, _marcaMeta),
      );
    } else if (isInserting) {
      context.missing(_marcaMeta);
    }
    if (data.containsKey('modelo')) {
      context.handle(
        _modeloMeta,
        modelo.isAcceptableOrUnknown(data['modelo']!, _modeloMeta),
      );
    } else if (isInserting) {
      context.missing(_modeloMeta);
    }
    if (data.containsKey('peso')) {
      context.handle(
        _pesoMeta,
        peso.isAcceptableOrUnknown(data['peso']!, _pesoMeta),
      );
    } else if (isInserting) {
      context.missing(_pesoMeta);
    }
    if (data.containsKey('capacidad')) {
      context.handle(
        _capacidadMeta,
        capacidad.isAcceptableOrUnknown(data['capacidad']!, _capacidadMeta),
      );
    } else if (isInserting) {
      context.missing(_capacidadMeta);
    }
    if (data.containsKey('empresa_id')) {
      context.handle(
        _empresaIdMeta,
        empresaId.isAcceptableOrUnknown(data['empresa_id']!, _empresaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_empresaIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FilaVehiculo map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FilaVehiculo(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      matricula: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}matricula'],
      )!,
      marca: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}marca'],
      )!,
      modelo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}modelo'],
      )!,
      peso: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peso'],
      )!,
      capacidad: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}capacidad'],
      )!,
      empresaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}empresa_id'],
      )!,
    );
  }

  @override
  $VehiculosTable createAlias(String alias) {
    return $VehiculosTable(attachedDatabase, alias);
  }
}

class FilaVehiculo extends DataClass implements Insertable<FilaVehiculo> {
  final String id;
  final String matricula;
  final String marca;
  final String modelo;
  final double peso;
  final double capacidad;
  final String empresaId;
  const FilaVehiculo({
    required this.id,
    required this.matricula,
    required this.marca,
    required this.modelo,
    required this.peso,
    required this.capacidad,
    required this.empresaId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['matricula'] = Variable<String>(matricula);
    map['marca'] = Variable<String>(marca);
    map['modelo'] = Variable<String>(modelo);
    map['peso'] = Variable<double>(peso);
    map['capacidad'] = Variable<double>(capacidad);
    map['empresa_id'] = Variable<String>(empresaId);
    return map;
  }

  VehiculosCompanion toCompanion(bool nullToAbsent) {
    return VehiculosCompanion(
      id: Value(id),
      matricula: Value(matricula),
      marca: Value(marca),
      modelo: Value(modelo),
      peso: Value(peso),
      capacidad: Value(capacidad),
      empresaId: Value(empresaId),
    );
  }

  factory FilaVehiculo.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FilaVehiculo(
      id: serializer.fromJson<String>(json['id']),
      matricula: serializer.fromJson<String>(json['matricula']),
      marca: serializer.fromJson<String>(json['marca']),
      modelo: serializer.fromJson<String>(json['modelo']),
      peso: serializer.fromJson<double>(json['peso']),
      capacidad: serializer.fromJson<double>(json['capacidad']),
      empresaId: serializer.fromJson<String>(json['empresaId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'matricula': serializer.toJson<String>(matricula),
      'marca': serializer.toJson<String>(marca),
      'modelo': serializer.toJson<String>(modelo),
      'peso': serializer.toJson<double>(peso),
      'capacidad': serializer.toJson<double>(capacidad),
      'empresaId': serializer.toJson<String>(empresaId),
    };
  }

  FilaVehiculo copyWith({
    String? id,
    String? matricula,
    String? marca,
    String? modelo,
    double? peso,
    double? capacidad,
    String? empresaId,
  }) => FilaVehiculo(
    id: id ?? this.id,
    matricula: matricula ?? this.matricula,
    marca: marca ?? this.marca,
    modelo: modelo ?? this.modelo,
    peso: peso ?? this.peso,
    capacidad: capacidad ?? this.capacidad,
    empresaId: empresaId ?? this.empresaId,
  );
  FilaVehiculo copyWithCompanion(VehiculosCompanion data) {
    return FilaVehiculo(
      id: data.id.present ? data.id.value : this.id,
      matricula: data.matricula.present ? data.matricula.value : this.matricula,
      marca: data.marca.present ? data.marca.value : this.marca,
      modelo: data.modelo.present ? data.modelo.value : this.modelo,
      peso: data.peso.present ? data.peso.value : this.peso,
      capacidad: data.capacidad.present ? data.capacidad.value : this.capacidad,
      empresaId: data.empresaId.present ? data.empresaId.value : this.empresaId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FilaVehiculo(')
          ..write('id: $id, ')
          ..write('matricula: $matricula, ')
          ..write('marca: $marca, ')
          ..write('modelo: $modelo, ')
          ..write('peso: $peso, ')
          ..write('capacidad: $capacidad, ')
          ..write('empresaId: $empresaId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, matricula, marca, modelo, peso, capacidad, empresaId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FilaVehiculo &&
          other.id == this.id &&
          other.matricula == this.matricula &&
          other.marca == this.marca &&
          other.modelo == this.modelo &&
          other.peso == this.peso &&
          other.capacidad == this.capacidad &&
          other.empresaId == this.empresaId);
}

class VehiculosCompanion extends UpdateCompanion<FilaVehiculo> {
  final Value<String> id;
  final Value<String> matricula;
  final Value<String> marca;
  final Value<String> modelo;
  final Value<double> peso;
  final Value<double> capacidad;
  final Value<String> empresaId;
  final Value<int> rowid;
  const VehiculosCompanion({
    this.id = const Value.absent(),
    this.matricula = const Value.absent(),
    this.marca = const Value.absent(),
    this.modelo = const Value.absent(),
    this.peso = const Value.absent(),
    this.capacidad = const Value.absent(),
    this.empresaId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VehiculosCompanion.insert({
    required String id,
    required String matricula,
    required String marca,
    required String modelo,
    required double peso,
    required double capacidad,
    required String empresaId,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       matricula = Value(matricula),
       marca = Value(marca),
       modelo = Value(modelo),
       peso = Value(peso),
       capacidad = Value(capacidad),
       empresaId = Value(empresaId);
  static Insertable<FilaVehiculo> custom({
    Expression<String>? id,
    Expression<String>? matricula,
    Expression<String>? marca,
    Expression<String>? modelo,
    Expression<double>? peso,
    Expression<double>? capacidad,
    Expression<String>? empresaId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (matricula != null) 'matricula': matricula,
      if (marca != null) 'marca': marca,
      if (modelo != null) 'modelo': modelo,
      if (peso != null) 'peso': peso,
      if (capacidad != null) 'capacidad': capacidad,
      if (empresaId != null) 'empresa_id': empresaId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VehiculosCompanion copyWith({
    Value<String>? id,
    Value<String>? matricula,
    Value<String>? marca,
    Value<String>? modelo,
    Value<double>? peso,
    Value<double>? capacidad,
    Value<String>? empresaId,
    Value<int>? rowid,
  }) {
    return VehiculosCompanion(
      id: id ?? this.id,
      matricula: matricula ?? this.matricula,
      marca: marca ?? this.marca,
      modelo: modelo ?? this.modelo,
      peso: peso ?? this.peso,
      capacidad: capacidad ?? this.capacidad,
      empresaId: empresaId ?? this.empresaId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (matricula.present) {
      map['matricula'] = Variable<String>(matricula.value);
    }
    if (marca.present) {
      map['marca'] = Variable<String>(marca.value);
    }
    if (modelo.present) {
      map['modelo'] = Variable<String>(modelo.value);
    }
    if (peso.present) {
      map['peso'] = Variable<double>(peso.value);
    }
    if (capacidad.present) {
      map['capacidad'] = Variable<double>(capacidad.value);
    }
    if (empresaId.present) {
      map['empresa_id'] = Variable<String>(empresaId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VehiculosCompanion(')
          ..write('id: $id, ')
          ..write('matricula: $matricula, ')
          ..write('marca: $marca, ')
          ..write('modelo: $modelo, ')
          ..write('peso: $peso, ')
          ..write('capacidad: $capacidad, ')
          ..write('empresaId: $empresaId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EventosTable extends Eventos with TableInfo<$EventosTable, FilaEvento> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EventosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _guiaIdMeta = const VerificationMeta('guiaId');
  @override
  late final GeneratedColumn<String> guiaId = GeneratedColumn<String>(
    'guia_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<TipoEvento, String> tipo =
      GeneratedColumn<String>(
        'tipo',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TipoEvento>($EventosTable.$convertertipo);
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pesoMeta = const VerificationMeta('peso');
  @override
  late final GeneratedColumn<double> peso = GeneratedColumn<double>(
    'peso',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descripcionMeta = const VerificationMeta(
    'descripcion',
  );
  @override
  late final GeneratedColumn<String> descripcion = GeneratedColumn<String>(
    'descripcion',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latitudMeta = const VerificationMeta(
    'latitud',
  );
  @override
  late final GeneratedColumn<double> latitud = GeneratedColumn<double>(
    'latitud',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudMeta = const VerificationMeta(
    'longitud',
  );
  @override
  late final GeneratedColumn<double> longitud = GeneratedColumn<double>(
    'longitud',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cantidadFotosMeta = const VerificationMeta(
    'cantidadFotos',
  );
  @override
  late final GeneratedColumn<int> cantidadFotos = GeneratedColumn<int>(
    'cantidad_fotos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _autogeneradoMeta = const VerificationMeta(
    'autogenerado',
  );
  @override
  late final GeneratedColumn<bool> autogenerado = GeneratedColumn<bool>(
    'autogenerado',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("autogenerado" IN (0, 1))',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<EstadoEnvioEvento, String>
  estadoEnvio = GeneratedColumn<String>(
    'estado_envio',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<EstadoEnvioEvento>($EventosTable.$converterestadoEnvio);
  static const VerificationMeta _codigoRechazoMeta = const VerificationMeta(
    'codigoRechazo',
  );
  @override
  late final GeneratedColumn<String> codigoRechazo = GeneratedColumn<String>(
    'codigo_rechazo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ordenMeta = const VerificationMeta('orden');
  @override
  late final GeneratedColumn<int> orden = GeneratedColumn<int>(
    'orden',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intentosMeta = const VerificationMeta(
    'intentos',
  );
  @override
  late final GeneratedColumn<int> intentos = GeneratedColumn<int>(
    'intentos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _choferCiMeta = const VerificationMeta(
    'choferCi',
  );
  @override
  late final GeneratedColumn<String> choferCi = GeneratedColumn<String>(
    'chofer_ci',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    guiaId,
    tipo,
    timestamp,
    peso,
    descripcion,
    latitud,
    longitud,
    cantidadFotos,
    autogenerado,
    estadoEnvio,
    codigoRechazo,
    orden,
    intentos,
    choferCi,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'eventos';
  @override
  VerificationContext validateIntegrity(
    Insertable<FilaEvento> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('guia_id')) {
      context.handle(
        _guiaIdMeta,
        guiaId.isAcceptableOrUnknown(data['guia_id']!, _guiaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_guiaIdMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('peso')) {
      context.handle(
        _pesoMeta,
        peso.isAcceptableOrUnknown(data['peso']!, _pesoMeta),
      );
    }
    if (data.containsKey('descripcion')) {
      context.handle(
        _descripcionMeta,
        descripcion.isAcceptableOrUnknown(
          data['descripcion']!,
          _descripcionMeta,
        ),
      );
    }
    if (data.containsKey('latitud')) {
      context.handle(
        _latitudMeta,
        latitud.isAcceptableOrUnknown(data['latitud']!, _latitudMeta),
      );
    }
    if (data.containsKey('longitud')) {
      context.handle(
        _longitudMeta,
        longitud.isAcceptableOrUnknown(data['longitud']!, _longitudMeta),
      );
    }
    if (data.containsKey('cantidad_fotos')) {
      context.handle(
        _cantidadFotosMeta,
        cantidadFotos.isAcceptableOrUnknown(
          data['cantidad_fotos']!,
          _cantidadFotosMeta,
        ),
      );
    }
    if (data.containsKey('autogenerado')) {
      context.handle(
        _autogeneradoMeta,
        autogenerado.isAcceptableOrUnknown(
          data['autogenerado']!,
          _autogeneradoMeta,
        ),
      );
    }
    if (data.containsKey('codigo_rechazo')) {
      context.handle(
        _codigoRechazoMeta,
        codigoRechazo.isAcceptableOrUnknown(
          data['codigo_rechazo']!,
          _codigoRechazoMeta,
        ),
      );
    }
    if (data.containsKey('orden')) {
      context.handle(
        _ordenMeta,
        orden.isAcceptableOrUnknown(data['orden']!, _ordenMeta),
      );
    } else if (isInserting) {
      context.missing(_ordenMeta);
    }
    if (data.containsKey('intentos')) {
      context.handle(
        _intentosMeta,
        intentos.isAcceptableOrUnknown(data['intentos']!, _intentosMeta),
      );
    }
    if (data.containsKey('chofer_ci')) {
      context.handle(
        _choferCiMeta,
        choferCi.isAcceptableOrUnknown(data['chofer_ci']!, _choferCiMeta),
      );
    } else if (isInserting) {
      context.missing(_choferCiMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FilaEvento map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FilaEvento(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      guiaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}guia_id'],
      )!,
      tipo: $EventosTable.$convertertipo.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tipo'],
        )!,
      ),
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
      peso: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peso'],
      ),
      descripcion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descripcion'],
      ),
      latitud: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitud'],
      ),
      longitud: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitud'],
      ),
      cantidadFotos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cantidad_fotos'],
      )!,
      autogenerado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}autogenerado'],
      ),
      estadoEnvio: $EventosTable.$converterestadoEnvio.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}estado_envio'],
        )!,
      ),
      codigoRechazo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}codigo_rechazo'],
      ),
      orden: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}orden'],
      )!,
      intentos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}intentos'],
      )!,
      choferCi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chofer_ci'],
      )!,
    );
  }

  @override
  $EventosTable createAlias(String alias) {
    return $EventosTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TipoEvento, String, String> $convertertipo =
      const EnumNameConverter<TipoEvento>(TipoEvento.values);
  static JsonTypeConverter2<EstadoEnvioEvento, String, String>
  $converterestadoEnvio = const EnumNameConverter<EstadoEnvioEvento>(
    EstadoEnvioEvento.values,
  );
}

class FilaEvento extends DataClass implements Insertable<FilaEvento> {
  /// UUID generado por quien registró el evento; el backend lo respeta.
  final String id;
  final String guiaId;
  final TipoEvento tipo;
  final DateTime timestamp;
  final double? peso;
  final String? descripcion;

  /// Dónde ocurrió, según el dispositivo; ambas `null` si no la tenía.
  final double? latitud;
  final double? longitud;

  /// Fotos según el backend; las locales están en `FotosEvento`.
  final int cantidadFotos;
  final bool? autogenerado;
  final EstadoEnvioEvento estadoEnvio;

  /// `codigo` del error del backend, si lo rechazó.
  final String? codigoRechazo;

  /// Orden de registro local: los pendientes se envían en este orden y no
  /// por [timestamp], que depende del reloj del dispositivo.
  final int orden;
  final int intentos;

  /// Cédula del chofer dueño: al volver a iniciar sesión se conservan solo
  /// sus eventos.
  final String choferCi;
  const FilaEvento({
    required this.id,
    required this.guiaId,
    required this.tipo,
    required this.timestamp,
    this.peso,
    this.descripcion,
    this.latitud,
    this.longitud,
    required this.cantidadFotos,
    this.autogenerado,
    required this.estadoEnvio,
    this.codigoRechazo,
    required this.orden,
    required this.intentos,
    required this.choferCi,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['guia_id'] = Variable<String>(guiaId);
    {
      map['tipo'] = Variable<String>($EventosTable.$convertertipo.toSql(tipo));
    }
    map['timestamp'] = Variable<DateTime>(timestamp);
    if (!nullToAbsent || peso != null) {
      map['peso'] = Variable<double>(peso);
    }
    if (!nullToAbsent || descripcion != null) {
      map['descripcion'] = Variable<String>(descripcion);
    }
    if (!nullToAbsent || latitud != null) {
      map['latitud'] = Variable<double>(latitud);
    }
    if (!nullToAbsent || longitud != null) {
      map['longitud'] = Variable<double>(longitud);
    }
    map['cantidad_fotos'] = Variable<int>(cantidadFotos);
    if (!nullToAbsent || autogenerado != null) {
      map['autogenerado'] = Variable<bool>(autogenerado);
    }
    {
      map['estado_envio'] = Variable<String>(
        $EventosTable.$converterestadoEnvio.toSql(estadoEnvio),
      );
    }
    if (!nullToAbsent || codigoRechazo != null) {
      map['codigo_rechazo'] = Variable<String>(codigoRechazo);
    }
    map['orden'] = Variable<int>(orden);
    map['intentos'] = Variable<int>(intentos);
    map['chofer_ci'] = Variable<String>(choferCi);
    return map;
  }

  EventosCompanion toCompanion(bool nullToAbsent) {
    return EventosCompanion(
      id: Value(id),
      guiaId: Value(guiaId),
      tipo: Value(tipo),
      timestamp: Value(timestamp),
      peso: peso == null && nullToAbsent ? const Value.absent() : Value(peso),
      descripcion: descripcion == null && nullToAbsent
          ? const Value.absent()
          : Value(descripcion),
      latitud: latitud == null && nullToAbsent
          ? const Value.absent()
          : Value(latitud),
      longitud: longitud == null && nullToAbsent
          ? const Value.absent()
          : Value(longitud),
      cantidadFotos: Value(cantidadFotos),
      autogenerado: autogenerado == null && nullToAbsent
          ? const Value.absent()
          : Value(autogenerado),
      estadoEnvio: Value(estadoEnvio),
      codigoRechazo: codigoRechazo == null && nullToAbsent
          ? const Value.absent()
          : Value(codigoRechazo),
      orden: Value(orden),
      intentos: Value(intentos),
      choferCi: Value(choferCi),
    );
  }

  factory FilaEvento.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FilaEvento(
      id: serializer.fromJson<String>(json['id']),
      guiaId: serializer.fromJson<String>(json['guiaId']),
      tipo: $EventosTable.$convertertipo.fromJson(
        serializer.fromJson<String>(json['tipo']),
      ),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      peso: serializer.fromJson<double?>(json['peso']),
      descripcion: serializer.fromJson<String?>(json['descripcion']),
      latitud: serializer.fromJson<double?>(json['latitud']),
      longitud: serializer.fromJson<double?>(json['longitud']),
      cantidadFotos: serializer.fromJson<int>(json['cantidadFotos']),
      autogenerado: serializer.fromJson<bool?>(json['autogenerado']),
      estadoEnvio: $EventosTable.$converterestadoEnvio.fromJson(
        serializer.fromJson<String>(json['estadoEnvio']),
      ),
      codigoRechazo: serializer.fromJson<String?>(json['codigoRechazo']),
      orden: serializer.fromJson<int>(json['orden']),
      intentos: serializer.fromJson<int>(json['intentos']),
      choferCi: serializer.fromJson<String>(json['choferCi']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'guiaId': serializer.toJson<String>(guiaId),
      'tipo': serializer.toJson<String>(
        $EventosTable.$convertertipo.toJson(tipo),
      ),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'peso': serializer.toJson<double?>(peso),
      'descripcion': serializer.toJson<String?>(descripcion),
      'latitud': serializer.toJson<double?>(latitud),
      'longitud': serializer.toJson<double?>(longitud),
      'cantidadFotos': serializer.toJson<int>(cantidadFotos),
      'autogenerado': serializer.toJson<bool?>(autogenerado),
      'estadoEnvio': serializer.toJson<String>(
        $EventosTable.$converterestadoEnvio.toJson(estadoEnvio),
      ),
      'codigoRechazo': serializer.toJson<String?>(codigoRechazo),
      'orden': serializer.toJson<int>(orden),
      'intentos': serializer.toJson<int>(intentos),
      'choferCi': serializer.toJson<String>(choferCi),
    };
  }

  FilaEvento copyWith({
    String? id,
    String? guiaId,
    TipoEvento? tipo,
    DateTime? timestamp,
    Value<double?> peso = const Value.absent(),
    Value<String?> descripcion = const Value.absent(),
    Value<double?> latitud = const Value.absent(),
    Value<double?> longitud = const Value.absent(),
    int? cantidadFotos,
    Value<bool?> autogenerado = const Value.absent(),
    EstadoEnvioEvento? estadoEnvio,
    Value<String?> codigoRechazo = const Value.absent(),
    int? orden,
    int? intentos,
    String? choferCi,
  }) => FilaEvento(
    id: id ?? this.id,
    guiaId: guiaId ?? this.guiaId,
    tipo: tipo ?? this.tipo,
    timestamp: timestamp ?? this.timestamp,
    peso: peso.present ? peso.value : this.peso,
    descripcion: descripcion.present ? descripcion.value : this.descripcion,
    latitud: latitud.present ? latitud.value : this.latitud,
    longitud: longitud.present ? longitud.value : this.longitud,
    cantidadFotos: cantidadFotos ?? this.cantidadFotos,
    autogenerado: autogenerado.present ? autogenerado.value : this.autogenerado,
    estadoEnvio: estadoEnvio ?? this.estadoEnvio,
    codigoRechazo: codigoRechazo.present
        ? codigoRechazo.value
        : this.codigoRechazo,
    orden: orden ?? this.orden,
    intentos: intentos ?? this.intentos,
    choferCi: choferCi ?? this.choferCi,
  );
  FilaEvento copyWithCompanion(EventosCompanion data) {
    return FilaEvento(
      id: data.id.present ? data.id.value : this.id,
      guiaId: data.guiaId.present ? data.guiaId.value : this.guiaId,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      peso: data.peso.present ? data.peso.value : this.peso,
      descripcion: data.descripcion.present
          ? data.descripcion.value
          : this.descripcion,
      latitud: data.latitud.present ? data.latitud.value : this.latitud,
      longitud: data.longitud.present ? data.longitud.value : this.longitud,
      cantidadFotos: data.cantidadFotos.present
          ? data.cantidadFotos.value
          : this.cantidadFotos,
      autogenerado: data.autogenerado.present
          ? data.autogenerado.value
          : this.autogenerado,
      estadoEnvio: data.estadoEnvio.present
          ? data.estadoEnvio.value
          : this.estadoEnvio,
      codigoRechazo: data.codigoRechazo.present
          ? data.codigoRechazo.value
          : this.codigoRechazo,
      orden: data.orden.present ? data.orden.value : this.orden,
      intentos: data.intentos.present ? data.intentos.value : this.intentos,
      choferCi: data.choferCi.present ? data.choferCi.value : this.choferCi,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FilaEvento(')
          ..write('id: $id, ')
          ..write('guiaId: $guiaId, ')
          ..write('tipo: $tipo, ')
          ..write('timestamp: $timestamp, ')
          ..write('peso: $peso, ')
          ..write('descripcion: $descripcion, ')
          ..write('latitud: $latitud, ')
          ..write('longitud: $longitud, ')
          ..write('cantidadFotos: $cantidadFotos, ')
          ..write('autogenerado: $autogenerado, ')
          ..write('estadoEnvio: $estadoEnvio, ')
          ..write('codigoRechazo: $codigoRechazo, ')
          ..write('orden: $orden, ')
          ..write('intentos: $intentos, ')
          ..write('choferCi: $choferCi')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    guiaId,
    tipo,
    timestamp,
    peso,
    descripcion,
    latitud,
    longitud,
    cantidadFotos,
    autogenerado,
    estadoEnvio,
    codigoRechazo,
    orden,
    intentos,
    choferCi,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FilaEvento &&
          other.id == this.id &&
          other.guiaId == this.guiaId &&
          other.tipo == this.tipo &&
          other.timestamp == this.timestamp &&
          other.peso == this.peso &&
          other.descripcion == this.descripcion &&
          other.latitud == this.latitud &&
          other.longitud == this.longitud &&
          other.cantidadFotos == this.cantidadFotos &&
          other.autogenerado == this.autogenerado &&
          other.estadoEnvio == this.estadoEnvio &&
          other.codigoRechazo == this.codigoRechazo &&
          other.orden == this.orden &&
          other.intentos == this.intentos &&
          other.choferCi == this.choferCi);
}

class EventosCompanion extends UpdateCompanion<FilaEvento> {
  final Value<String> id;
  final Value<String> guiaId;
  final Value<TipoEvento> tipo;
  final Value<DateTime> timestamp;
  final Value<double?> peso;
  final Value<String?> descripcion;
  final Value<double?> latitud;
  final Value<double?> longitud;
  final Value<int> cantidadFotos;
  final Value<bool?> autogenerado;
  final Value<EstadoEnvioEvento> estadoEnvio;
  final Value<String?> codigoRechazo;
  final Value<int> orden;
  final Value<int> intentos;
  final Value<String> choferCi;
  final Value<int> rowid;
  const EventosCompanion({
    this.id = const Value.absent(),
    this.guiaId = const Value.absent(),
    this.tipo = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.peso = const Value.absent(),
    this.descripcion = const Value.absent(),
    this.latitud = const Value.absent(),
    this.longitud = const Value.absent(),
    this.cantidadFotos = const Value.absent(),
    this.autogenerado = const Value.absent(),
    this.estadoEnvio = const Value.absent(),
    this.codigoRechazo = const Value.absent(),
    this.orden = const Value.absent(),
    this.intentos = const Value.absent(),
    this.choferCi = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EventosCompanion.insert({
    required String id,
    required String guiaId,
    required TipoEvento tipo,
    required DateTime timestamp,
    this.peso = const Value.absent(),
    this.descripcion = const Value.absent(),
    this.latitud = const Value.absent(),
    this.longitud = const Value.absent(),
    this.cantidadFotos = const Value.absent(),
    this.autogenerado = const Value.absent(),
    required EstadoEnvioEvento estadoEnvio,
    this.codigoRechazo = const Value.absent(),
    required int orden,
    this.intentos = const Value.absent(),
    required String choferCi,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       guiaId = Value(guiaId),
       tipo = Value(tipo),
       timestamp = Value(timestamp),
       estadoEnvio = Value(estadoEnvio),
       orden = Value(orden),
       choferCi = Value(choferCi);
  static Insertable<FilaEvento> custom({
    Expression<String>? id,
    Expression<String>? guiaId,
    Expression<String>? tipo,
    Expression<DateTime>? timestamp,
    Expression<double>? peso,
    Expression<String>? descripcion,
    Expression<double>? latitud,
    Expression<double>? longitud,
    Expression<int>? cantidadFotos,
    Expression<bool>? autogenerado,
    Expression<String>? estadoEnvio,
    Expression<String>? codigoRechazo,
    Expression<int>? orden,
    Expression<int>? intentos,
    Expression<String>? choferCi,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (guiaId != null) 'guia_id': guiaId,
      if (tipo != null) 'tipo': tipo,
      if (timestamp != null) 'timestamp': timestamp,
      if (peso != null) 'peso': peso,
      if (descripcion != null) 'descripcion': descripcion,
      if (latitud != null) 'latitud': latitud,
      if (longitud != null) 'longitud': longitud,
      if (cantidadFotos != null) 'cantidad_fotos': cantidadFotos,
      if (autogenerado != null) 'autogenerado': autogenerado,
      if (estadoEnvio != null) 'estado_envio': estadoEnvio,
      if (codigoRechazo != null) 'codigo_rechazo': codigoRechazo,
      if (orden != null) 'orden': orden,
      if (intentos != null) 'intentos': intentos,
      if (choferCi != null) 'chofer_ci': choferCi,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EventosCompanion copyWith({
    Value<String>? id,
    Value<String>? guiaId,
    Value<TipoEvento>? tipo,
    Value<DateTime>? timestamp,
    Value<double?>? peso,
    Value<String?>? descripcion,
    Value<double?>? latitud,
    Value<double?>? longitud,
    Value<int>? cantidadFotos,
    Value<bool?>? autogenerado,
    Value<EstadoEnvioEvento>? estadoEnvio,
    Value<String?>? codigoRechazo,
    Value<int>? orden,
    Value<int>? intentos,
    Value<String>? choferCi,
    Value<int>? rowid,
  }) {
    return EventosCompanion(
      id: id ?? this.id,
      guiaId: guiaId ?? this.guiaId,
      tipo: tipo ?? this.tipo,
      timestamp: timestamp ?? this.timestamp,
      peso: peso ?? this.peso,
      descripcion: descripcion ?? this.descripcion,
      latitud: latitud ?? this.latitud,
      longitud: longitud ?? this.longitud,
      cantidadFotos: cantidadFotos ?? this.cantidadFotos,
      autogenerado: autogenerado ?? this.autogenerado,
      estadoEnvio: estadoEnvio ?? this.estadoEnvio,
      codigoRechazo: codigoRechazo ?? this.codigoRechazo,
      orden: orden ?? this.orden,
      intentos: intentos ?? this.intentos,
      choferCi: choferCi ?? this.choferCi,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (guiaId.present) {
      map['guia_id'] = Variable<String>(guiaId.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(
        $EventosTable.$convertertipo.toSql(tipo.value),
      );
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (peso.present) {
      map['peso'] = Variable<double>(peso.value);
    }
    if (descripcion.present) {
      map['descripcion'] = Variable<String>(descripcion.value);
    }
    if (latitud.present) {
      map['latitud'] = Variable<double>(latitud.value);
    }
    if (longitud.present) {
      map['longitud'] = Variable<double>(longitud.value);
    }
    if (cantidadFotos.present) {
      map['cantidad_fotos'] = Variable<int>(cantidadFotos.value);
    }
    if (autogenerado.present) {
      map['autogenerado'] = Variable<bool>(autogenerado.value);
    }
    if (estadoEnvio.present) {
      map['estado_envio'] = Variable<String>(
        $EventosTable.$converterestadoEnvio.toSql(estadoEnvio.value),
      );
    }
    if (codigoRechazo.present) {
      map['codigo_rechazo'] = Variable<String>(codigoRechazo.value);
    }
    if (orden.present) {
      map['orden'] = Variable<int>(orden.value);
    }
    if (intentos.present) {
      map['intentos'] = Variable<int>(intentos.value);
    }
    if (choferCi.present) {
      map['chofer_ci'] = Variable<String>(choferCi.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EventosCompanion(')
          ..write('id: $id, ')
          ..write('guiaId: $guiaId, ')
          ..write('tipo: $tipo, ')
          ..write('timestamp: $timestamp, ')
          ..write('peso: $peso, ')
          ..write('descripcion: $descripcion, ')
          ..write('latitud: $latitud, ')
          ..write('longitud: $longitud, ')
          ..write('cantidadFotos: $cantidadFotos, ')
          ..write('autogenerado: $autogenerado, ')
          ..write('estadoEnvio: $estadoEnvio, ')
          ..write('codigoRechazo: $codigoRechazo, ')
          ..write('orden: $orden, ')
          ..write('intentos: $intentos, ')
          ..write('choferCi: $choferCi, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FotosEventoTable extends FotosEvento
    with TableInfo<$FotosEventoTable, FilaFotoEvento> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FotosEventoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _eventoIdMeta = const VerificationMeta(
    'eventoId',
  );
  @override
  late final GeneratedColumn<String> eventoId = GeneratedColumn<String>(
    'evento_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _posicionMeta = const VerificationMeta(
    'posicion',
  );
  @override
  late final GeneratedColumn<int> posicion = GeneratedColumn<int>(
    'posicion',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rutaMeta = const VerificationMeta('ruta');
  @override
  late final GeneratedColumn<String> ruta = GeneratedColumn<String>(
    'ruta',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [eventoId, posicion, ruta];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fotos_evento';
  @override
  VerificationContext validateIntegrity(
    Insertable<FilaFotoEvento> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('evento_id')) {
      context.handle(
        _eventoIdMeta,
        eventoId.isAcceptableOrUnknown(data['evento_id']!, _eventoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_eventoIdMeta);
    }
    if (data.containsKey('posicion')) {
      context.handle(
        _posicionMeta,
        posicion.isAcceptableOrUnknown(data['posicion']!, _posicionMeta),
      );
    } else if (isInserting) {
      context.missing(_posicionMeta);
    }
    if (data.containsKey('ruta')) {
      context.handle(
        _rutaMeta,
        ruta.isAcceptableOrUnknown(data['ruta']!, _rutaMeta),
      );
    } else if (isInserting) {
      context.missing(_rutaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {eventoId, posicion};
  @override
  FilaFotoEvento map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FilaFotoEvento(
      eventoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}evento_id'],
      )!,
      posicion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}posicion'],
      )!,
      ruta: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ruta'],
      )!,
    );
  }

  @override
  $FotosEventoTable createAlias(String alias) {
    return $FotosEventoTable(attachedDatabase, alias);
  }
}

class FilaFotoEvento extends DataClass implements Insertable<FilaFotoEvento> {
  final String eventoId;

  /// Orden en que se suben, desde 0.
  final int posicion;

  /// Relativa al directorio de soporte de la app: en iOS la ruta absoluta
  /// del contenedor cambia entre actualizaciones.
  final String ruta;
  const FilaFotoEvento({
    required this.eventoId,
    required this.posicion,
    required this.ruta,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['evento_id'] = Variable<String>(eventoId);
    map['posicion'] = Variable<int>(posicion);
    map['ruta'] = Variable<String>(ruta);
    return map;
  }

  FotosEventoCompanion toCompanion(bool nullToAbsent) {
    return FotosEventoCompanion(
      eventoId: Value(eventoId),
      posicion: Value(posicion),
      ruta: Value(ruta),
    );
  }

  factory FilaFotoEvento.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FilaFotoEvento(
      eventoId: serializer.fromJson<String>(json['eventoId']),
      posicion: serializer.fromJson<int>(json['posicion']),
      ruta: serializer.fromJson<String>(json['ruta']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'eventoId': serializer.toJson<String>(eventoId),
      'posicion': serializer.toJson<int>(posicion),
      'ruta': serializer.toJson<String>(ruta),
    };
  }

  FilaFotoEvento copyWith({String? eventoId, int? posicion, String? ruta}) =>
      FilaFotoEvento(
        eventoId: eventoId ?? this.eventoId,
        posicion: posicion ?? this.posicion,
        ruta: ruta ?? this.ruta,
      );
  FilaFotoEvento copyWithCompanion(FotosEventoCompanion data) {
    return FilaFotoEvento(
      eventoId: data.eventoId.present ? data.eventoId.value : this.eventoId,
      posicion: data.posicion.present ? data.posicion.value : this.posicion,
      ruta: data.ruta.present ? data.ruta.value : this.ruta,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FilaFotoEvento(')
          ..write('eventoId: $eventoId, ')
          ..write('posicion: $posicion, ')
          ..write('ruta: $ruta')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(eventoId, posicion, ruta);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FilaFotoEvento &&
          other.eventoId == this.eventoId &&
          other.posicion == this.posicion &&
          other.ruta == this.ruta);
}

class FotosEventoCompanion extends UpdateCompanion<FilaFotoEvento> {
  final Value<String> eventoId;
  final Value<int> posicion;
  final Value<String> ruta;
  final Value<int> rowid;
  const FotosEventoCompanion({
    this.eventoId = const Value.absent(),
    this.posicion = const Value.absent(),
    this.ruta = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FotosEventoCompanion.insert({
    required String eventoId,
    required int posicion,
    required String ruta,
    this.rowid = const Value.absent(),
  }) : eventoId = Value(eventoId),
       posicion = Value(posicion),
       ruta = Value(ruta);
  static Insertable<FilaFotoEvento> custom({
    Expression<String>? eventoId,
    Expression<int>? posicion,
    Expression<String>? ruta,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (eventoId != null) 'evento_id': eventoId,
      if (posicion != null) 'posicion': posicion,
      if (ruta != null) 'ruta': ruta,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FotosEventoCompanion copyWith({
    Value<String>? eventoId,
    Value<int>? posicion,
    Value<String>? ruta,
    Value<int>? rowid,
  }) {
    return FotosEventoCompanion(
      eventoId: eventoId ?? this.eventoId,
      posicion: posicion ?? this.posicion,
      ruta: ruta ?? this.ruta,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (eventoId.present) {
      map['evento_id'] = Variable<String>(eventoId.value);
    }
    if (posicion.present) {
      map['posicion'] = Variable<int>(posicion.value);
    }
    if (ruta.present) {
      map['ruta'] = Variable<String>(ruta.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FotosEventoCompanion(')
          ..write('eventoId: $eventoId, ')
          ..write('posicion: $posicion, ')
          ..write('ruta: $ruta, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RutasGuiaTable extends RutasGuia
    with TableInfo<$RutasGuiaTable, FilaRutaGuia> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RutasGuiaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _guiaIdMeta = const VerificationMeta('guiaId');
  @override
  late final GeneratedColumn<String> guiaId = GeneratedColumn<String>(
    'guia_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _polilineaMeta = const VerificationMeta(
    'polilinea',
  );
  @override
  late final GeneratedColumn<String> polilinea = GeneratedColumn<String>(
    'polilinea',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _distanciaKmMeta = const VerificationMeta(
    'distanciaKm',
  );
  @override
  late final GeneratedColumn<double> distanciaKm = GeneratedColumn<double>(
    'distancia_km',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _duracionSegundosMeta = const VerificationMeta(
    'duracionSegundos',
  );
  @override
  late final GeneratedColumn<int> duracionSegundos = GeneratedColumn<int>(
    'duracion_segundos',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    guiaId,
    polilinea,
    distanciaKm,
    duracionSegundos,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rutas_guia';
  @override
  VerificationContext validateIntegrity(
    Insertable<FilaRutaGuia> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('guia_id')) {
      context.handle(
        _guiaIdMeta,
        guiaId.isAcceptableOrUnknown(data['guia_id']!, _guiaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_guiaIdMeta);
    }
    if (data.containsKey('polilinea')) {
      context.handle(
        _polilineaMeta,
        polilinea.isAcceptableOrUnknown(data['polilinea']!, _polilineaMeta),
      );
    }
    if (data.containsKey('distancia_km')) {
      context.handle(
        _distanciaKmMeta,
        distanciaKm.isAcceptableOrUnknown(
          data['distancia_km']!,
          _distanciaKmMeta,
        ),
      );
    }
    if (data.containsKey('duracion_segundos')) {
      context.handle(
        _duracionSegundosMeta,
        duracionSegundos.isAcceptableOrUnknown(
          data['duracion_segundos']!,
          _duracionSegundosMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {guiaId};
  @override
  FilaRutaGuia map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FilaRutaGuia(
      guiaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}guia_id'],
      )!,
      polilinea: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}polilinea'],
      ),
      distanciaKm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}distancia_km'],
      ),
      duracionSegundos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duracion_segundos'],
      ),
    );
  }

  @override
  $RutasGuiaTable createAlias(String alias) {
    return $RutasGuiaTable(attachedDatabase, alias);
  }
}

class FilaRutaGuia extends DataClass implements Insertable<FilaRutaGuia> {
  final String guiaId;

  /// *Encoded Polyline* de Google, tal como llega: se decodifica al leerla.
  final String? polilinea;
  final double? distanciaKm;
  final int? duracionSegundos;
  const FilaRutaGuia({
    required this.guiaId,
    this.polilinea,
    this.distanciaKm,
    this.duracionSegundos,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['guia_id'] = Variable<String>(guiaId);
    if (!nullToAbsent || polilinea != null) {
      map['polilinea'] = Variable<String>(polilinea);
    }
    if (!nullToAbsent || distanciaKm != null) {
      map['distancia_km'] = Variable<double>(distanciaKm);
    }
    if (!nullToAbsent || duracionSegundos != null) {
      map['duracion_segundos'] = Variable<int>(duracionSegundos);
    }
    return map;
  }

  RutasGuiaCompanion toCompanion(bool nullToAbsent) {
    return RutasGuiaCompanion(
      guiaId: Value(guiaId),
      polilinea: polilinea == null && nullToAbsent
          ? const Value.absent()
          : Value(polilinea),
      distanciaKm: distanciaKm == null && nullToAbsent
          ? const Value.absent()
          : Value(distanciaKm),
      duracionSegundos: duracionSegundos == null && nullToAbsent
          ? const Value.absent()
          : Value(duracionSegundos),
    );
  }

  factory FilaRutaGuia.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FilaRutaGuia(
      guiaId: serializer.fromJson<String>(json['guiaId']),
      polilinea: serializer.fromJson<String?>(json['polilinea']),
      distanciaKm: serializer.fromJson<double?>(json['distanciaKm']),
      duracionSegundos: serializer.fromJson<int?>(json['duracionSegundos']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'guiaId': serializer.toJson<String>(guiaId),
      'polilinea': serializer.toJson<String?>(polilinea),
      'distanciaKm': serializer.toJson<double?>(distanciaKm),
      'duracionSegundos': serializer.toJson<int?>(duracionSegundos),
    };
  }

  FilaRutaGuia copyWith({
    String? guiaId,
    Value<String?> polilinea = const Value.absent(),
    Value<double?> distanciaKm = const Value.absent(),
    Value<int?> duracionSegundos = const Value.absent(),
  }) => FilaRutaGuia(
    guiaId: guiaId ?? this.guiaId,
    polilinea: polilinea.present ? polilinea.value : this.polilinea,
    distanciaKm: distanciaKm.present ? distanciaKm.value : this.distanciaKm,
    duracionSegundos: duracionSegundos.present
        ? duracionSegundos.value
        : this.duracionSegundos,
  );
  FilaRutaGuia copyWithCompanion(RutasGuiaCompanion data) {
    return FilaRutaGuia(
      guiaId: data.guiaId.present ? data.guiaId.value : this.guiaId,
      polilinea: data.polilinea.present ? data.polilinea.value : this.polilinea,
      distanciaKm: data.distanciaKm.present
          ? data.distanciaKm.value
          : this.distanciaKm,
      duracionSegundos: data.duracionSegundos.present
          ? data.duracionSegundos.value
          : this.duracionSegundos,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FilaRutaGuia(')
          ..write('guiaId: $guiaId, ')
          ..write('polilinea: $polilinea, ')
          ..write('distanciaKm: $distanciaKm, ')
          ..write('duracionSegundos: $duracionSegundos')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(guiaId, polilinea, distanciaKm, duracionSegundos);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FilaRutaGuia &&
          other.guiaId == this.guiaId &&
          other.polilinea == this.polilinea &&
          other.distanciaKm == this.distanciaKm &&
          other.duracionSegundos == this.duracionSegundos);
}

class RutasGuiaCompanion extends UpdateCompanion<FilaRutaGuia> {
  final Value<String> guiaId;
  final Value<String?> polilinea;
  final Value<double?> distanciaKm;
  final Value<int?> duracionSegundos;
  final Value<int> rowid;
  const RutasGuiaCompanion({
    this.guiaId = const Value.absent(),
    this.polilinea = const Value.absent(),
    this.distanciaKm = const Value.absent(),
    this.duracionSegundos = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RutasGuiaCompanion.insert({
    required String guiaId,
    this.polilinea = const Value.absent(),
    this.distanciaKm = const Value.absent(),
    this.duracionSegundos = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : guiaId = Value(guiaId);
  static Insertable<FilaRutaGuia> custom({
    Expression<String>? guiaId,
    Expression<String>? polilinea,
    Expression<double>? distanciaKm,
    Expression<int>? duracionSegundos,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (guiaId != null) 'guia_id': guiaId,
      if (polilinea != null) 'polilinea': polilinea,
      if (distanciaKm != null) 'distancia_km': distanciaKm,
      if (duracionSegundos != null) 'duracion_segundos': duracionSegundos,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RutasGuiaCompanion copyWith({
    Value<String>? guiaId,
    Value<String?>? polilinea,
    Value<double?>? distanciaKm,
    Value<int?>? duracionSegundos,
    Value<int>? rowid,
  }) {
    return RutasGuiaCompanion(
      guiaId: guiaId ?? this.guiaId,
      polilinea: polilinea ?? this.polilinea,
      distanciaKm: distanciaKm ?? this.distanciaKm,
      duracionSegundos: duracionSegundos ?? this.duracionSegundos,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (guiaId.present) {
      map['guia_id'] = Variable<String>(guiaId.value);
    }
    if (polilinea.present) {
      map['polilinea'] = Variable<String>(polilinea.value);
    }
    if (distanciaKm.present) {
      map['distancia_km'] = Variable<double>(distanciaKm.value);
    }
    if (duracionSegundos.present) {
      map['duracion_segundos'] = Variable<int>(duracionSegundos.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RutasGuiaCompanion(')
          ..write('guiaId: $guiaId, ')
          ..write('polilinea: $polilinea, ')
          ..write('distanciaKm: $distanciaKm, ')
          ..write('duracionSegundos: $duracionSegundos, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $GuiasTable guias = $GuiasTable(this);
  late final $EmpresasTable empresas = $EmpresasTable(this);
  late final $SincronizacionesTable sincronizaciones = $SincronizacionesTable(
    this,
  );
  late final $VehiculosTable vehiculos = $VehiculosTable(this);
  late final $EventosTable eventos = $EventosTable(this);
  late final $FotosEventoTable fotosEvento = $FotosEventoTable(this);
  late final $RutasGuiaTable rutasGuia = $RutasGuiaTable(this);
  late final GuiasDao guiasDao = GuiasDao(this as AppDatabase);
  late final EmpresasDao empresasDao = EmpresasDao(this as AppDatabase);
  late final VehiculosDao vehiculosDao = VehiculosDao(this as AppDatabase);
  late final EventosDao eventosDao = EventosDao(this as AppDatabase);
  late final RutasGuiaDao rutasGuiaDao = RutasGuiaDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    guias,
    empresas,
    sincronizaciones,
    vehiculos,
    eventos,
    fotosEvento,
    rutasGuia,
  ];
}

typedef $$GuiasTableCreateCompanionBuilder = GuiasCompanion Function({
  required String id,
  required String empresaId,
  required Rubro rubroCliente,
  required TipoCarga tipoCarga,
  required double pesoCarga,
  required String fecha,
  required String origen,
  required String destino,
  required double latitudOrigen,
  required double longitudOrigen,
  required double latitudDestino,
  required double longitudDestino,
  required EstadoGuia estado,
  Value<String?> vehiculoId,
  Value<String?> choferId,
  required DateTime creado,
  Value<int> rowid,
});
typedef $$GuiasTableUpdateCompanionBuilder = GuiasCompanion Function({
  Value<String> id,
  Value<String> empresaId,
  Value<Rubro> rubroCliente,
  Value<TipoCarga> tipoCarga,
  Value<double> pesoCarga,
  Value<String> fecha,
  Value<String> origen,
  Value<String> destino,
  Value<double> latitudOrigen,
  Value<double> longitudOrigen,
  Value<double> latitudDestino,
  Value<double> longitudDestino,
  Value<EstadoGuia> estado,
  Value<String?> vehiculoId,
  Value<String?> choferId,
  Value<DateTime> creado,
  Value<int> rowid,
});

class $$GuiasTableFilterComposer extends Composer<_$AppDatabase, $GuiasTable> {
  $$GuiasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get empresaId => $composableBuilder(
    column: $table.empresaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Rubro, Rubro, String> get rubroCliente =>
      $composableBuilder(
        column: $table.rubroCliente,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<TipoCarga, TipoCarga, String> get tipoCarga =>
      $composableBuilder(
        column: $table.tipoCarga,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<double> get pesoCarga => $composableBuilder(
    column: $table.pesoCarga,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get origen => $composableBuilder(
    column: $table.origen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get destino => $composableBuilder(
    column: $table.destino,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitudOrigen => $composableBuilder(
    column: $table.latitudOrigen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitudOrigen => $composableBuilder(
    column: $table.longitudOrigen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitudDestino => $composableBuilder(
    column: $table.latitudDestino,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitudDestino => $composableBuilder(
    column: $table.longitudDestino,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<EstadoGuia, EstadoGuia, String> get estado =>
      $composableBuilder(
        column: $table.estado,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get vehiculoId => $composableBuilder(
    column: $table.vehiculoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get choferId => $composableBuilder(
    column: $table.choferId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creado => $composableBuilder(
    column: $table.creado,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GuiasTableOrderingComposer
    extends Composer<_$AppDatabase, $GuiasTable> {
  $$GuiasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get empresaId => $composableBuilder(
    column: $table.empresaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rubroCliente => $composableBuilder(
    column: $table.rubroCliente,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipoCarga => $composableBuilder(
    column: $table.tipoCarga,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pesoCarga => $composableBuilder(
    column: $table.pesoCarga,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get origen => $composableBuilder(
    column: $table.origen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get destino => $composableBuilder(
    column: $table.destino,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitudOrigen => $composableBuilder(
    column: $table.latitudOrigen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitudOrigen => $composableBuilder(
    column: $table.longitudOrigen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitudDestino => $composableBuilder(
    column: $table.latitudDestino,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitudDestino => $composableBuilder(
    column: $table.longitudDestino,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vehiculoId => $composableBuilder(
    column: $table.vehiculoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get choferId => $composableBuilder(
    column: $table.choferId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creado => $composableBuilder(
    column: $table.creado,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GuiasTableAnnotationComposer
    extends Composer<_$AppDatabase, $GuiasTable> {
  $$GuiasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get empresaId =>
      $composableBuilder(column: $table.empresaId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Rubro, String> get rubroCliente =>
      $composableBuilder(
        column: $table.rubroCliente,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<TipoCarga, String> get tipoCarga =>
      $composableBuilder(column: $table.tipoCarga, builder: (column) => column);

  GeneratedColumn<double> get pesoCarga =>
      $composableBuilder(column: $table.pesoCarga, builder: (column) => column);

  GeneratedColumn<String> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  GeneratedColumn<String> get origen =>
      $composableBuilder(column: $table.origen, builder: (column) => column);

  GeneratedColumn<String> get destino =>
      $composableBuilder(column: $table.destino, builder: (column) => column);

  GeneratedColumn<double> get latitudOrigen => $composableBuilder(
    column: $table.latitudOrigen,
    builder: (column) => column,
  );

  GeneratedColumn<double> get longitudOrigen => $composableBuilder(
    column: $table.longitudOrigen,
    builder: (column) => column,
  );

  GeneratedColumn<double> get latitudDestino => $composableBuilder(
    column: $table.latitudDestino,
    builder: (column) => column,
  );

  GeneratedColumn<double> get longitudDestino => $composableBuilder(
    column: $table.longitudDestino,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<EstadoGuia, String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<String> get vehiculoId => $composableBuilder(
    column: $table.vehiculoId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get choferId =>
      $composableBuilder(column: $table.choferId, builder: (column) => column);

  GeneratedColumn<DateTime> get creado =>
      $composableBuilder(column: $table.creado, builder: (column) => column);
}

class $$GuiasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GuiasTable,
          FilaGuia,
          $$GuiasTableFilterComposer,
          $$GuiasTableOrderingComposer,
          $$GuiasTableAnnotationComposer,
          $$GuiasTableCreateCompanionBuilder,
          $$GuiasTableUpdateCompanionBuilder,
          (FilaGuia, BaseReferences<_$AppDatabase, $GuiasTable, FilaGuia>),
          FilaGuia,
          PrefetchHooks Function()
        > {
  $$GuiasTableTableManager(_$AppDatabase db, $GuiasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GuiasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GuiasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GuiasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> empresaId = const Value.absent(),
                Value<Rubro> rubroCliente = const Value.absent(),
                Value<TipoCarga> tipoCarga = const Value.absent(),
                Value<double> pesoCarga = const Value.absent(),
                Value<String> fecha = const Value.absent(),
                Value<String> origen = const Value.absent(),
                Value<String> destino = const Value.absent(),
                Value<double> latitudOrigen = const Value.absent(),
                Value<double> longitudOrigen = const Value.absent(),
                Value<double> latitudDestino = const Value.absent(),
                Value<double> longitudDestino = const Value.absent(),
                Value<EstadoGuia> estado = const Value.absent(),
                Value<String?> vehiculoId = const Value.absent(),
                Value<String?> choferId = const Value.absent(),
                Value<DateTime> creado = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GuiasCompanion(
                id: id,
                empresaId: empresaId,
                rubroCliente: rubroCliente,
                tipoCarga: tipoCarga,
                pesoCarga: pesoCarga,
                fecha: fecha,
                origen: origen,
                destino: destino,
                latitudOrigen: latitudOrigen,
                longitudOrigen: longitudOrigen,
                latitudDestino: latitudDestino,
                longitudDestino: longitudDestino,
                estado: estado,
                vehiculoId: vehiculoId,
                choferId: choferId,
                creado: creado,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String empresaId,
                required Rubro rubroCliente,
                required TipoCarga tipoCarga,
                required double pesoCarga,
                required String fecha,
                required String origen,
                required String destino,
                required double latitudOrigen,
                required double longitudOrigen,
                required double latitudDestino,
                required double longitudDestino,
                required EstadoGuia estado,
                Value<String?> vehiculoId = const Value.absent(),
                Value<String?> choferId = const Value.absent(),
                required DateTime creado,
                Value<int> rowid = const Value.absent(),
              }) => GuiasCompanion.insert(
                id: id,
                empresaId: empresaId,
                rubroCliente: rubroCliente,
                tipoCarga: tipoCarga,
                pesoCarga: pesoCarga,
                fecha: fecha,
                origen: origen,
                destino: destino,
                latitudOrigen: latitudOrigen,
                longitudOrigen: longitudOrigen,
                latitudDestino: latitudDestino,
                longitudDestino: longitudDestino,
                estado: estado,
                vehiculoId: vehiculoId,
                choferId: choferId,
                creado: creado,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GuiasTable, FilaGuia>(table),
                  BaseReferences<_$AppDatabase, $GuiasTable, FilaGuia>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GuiasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GuiasTable,
      FilaGuia,
      $$GuiasTableFilterComposer,
      $$GuiasTableOrderingComposer,
      $$GuiasTableAnnotationComposer,
      $$GuiasTableCreateCompanionBuilder,
      $$GuiasTableUpdateCompanionBuilder,
      (FilaGuia, BaseReferences<_$AppDatabase, $GuiasTable, FilaGuia>),
      FilaGuia,
      PrefetchHooks Function()
    >;
typedef $$EmpresasTableCreateCompanionBuilder = EmpresasCompanion Function({
  required String id,
  required String nombre,
  required String numero,
  required Rubro rubro,
  Value<int> rowid,
});
typedef $$EmpresasTableUpdateCompanionBuilder = EmpresasCompanion Function({
  Value<String> id,
  Value<String> nombre,
  Value<String> numero,
  Value<Rubro> rubro,
  Value<int> rowid,
});

class $$EmpresasTableFilterComposer
    extends Composer<_$AppDatabase, $EmpresasTable> {
  $$EmpresasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get numero => $composableBuilder(
    column: $table.numero,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Rubro, Rubro, String> get rubro =>
      $composableBuilder(
        column: $table.rubro,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$EmpresasTableOrderingComposer
    extends Composer<_$AppDatabase, $EmpresasTable> {
  $$EmpresasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get numero => $composableBuilder(
    column: $table.numero,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rubro => $composableBuilder(
    column: $table.rubro,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EmpresasTableAnnotationComposer
    extends Composer<_$AppDatabase, $EmpresasTable> {
  $$EmpresasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get numero =>
      $composableBuilder(column: $table.numero, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Rubro, String> get rubro =>
      $composableBuilder(column: $table.rubro, builder: (column) => column);
}

class $$EmpresasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EmpresasTable,
          FilaEmpresa,
          $$EmpresasTableFilterComposer,
          $$EmpresasTableOrderingComposer,
          $$EmpresasTableAnnotationComposer,
          $$EmpresasTableCreateCompanionBuilder,
          $$EmpresasTableUpdateCompanionBuilder,
          (
            FilaEmpresa,
            BaseReferences<_$AppDatabase, $EmpresasTable, FilaEmpresa>,
          ),
          FilaEmpresa,
          PrefetchHooks Function()
        > {
  $$EmpresasTableTableManager(_$AppDatabase db, $EmpresasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EmpresasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EmpresasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EmpresasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String> numero = const Value.absent(),
                Value<Rubro> rubro = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EmpresasCompanion(
                id: id,
                nombre: nombre,
                numero: numero,
                rubro: rubro,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String nombre,
                required String numero,
                required Rubro rubro,
                Value<int> rowid = const Value.absent(),
              }) => EmpresasCompanion.insert(
                id: id,
                nombre: nombre,
                numero: numero,
                rubro: rubro,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EmpresasTable, FilaEmpresa>(table),
                  BaseReferences<_$AppDatabase, $EmpresasTable, FilaEmpresa>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EmpresasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EmpresasTable,
      FilaEmpresa,
      $$EmpresasTableFilterComposer,
      $$EmpresasTableOrderingComposer,
      $$EmpresasTableAnnotationComposer,
      $$EmpresasTableCreateCompanionBuilder,
      $$EmpresasTableUpdateCompanionBuilder,
      (FilaEmpresa, BaseReferences<_$AppDatabase, $EmpresasTable, FilaEmpresa>),
      FilaEmpresa,
      PrefetchHooks Function()
    >;
typedef $$SincronizacionesTableCreateCompanionBuilder =
    SincronizacionesCompanion Function({
      required String recurso,
      required DateTime ultimaEn,
      Value<int> rowid,
    });
typedef $$SincronizacionesTableUpdateCompanionBuilder =
    SincronizacionesCompanion Function({
      Value<String> recurso,
      Value<DateTime> ultimaEn,
      Value<int> rowid,
    });

class $$SincronizacionesTableFilterComposer
    extends Composer<_$AppDatabase, $SincronizacionesTable> {
  $$SincronizacionesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get recurso => $composableBuilder(
    column: $table.recurso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get ultimaEn => $composableBuilder(
    column: $table.ultimaEn,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SincronizacionesTableOrderingComposer
    extends Composer<_$AppDatabase, $SincronizacionesTable> {
  $$SincronizacionesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get recurso => $composableBuilder(
    column: $table.recurso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get ultimaEn => $composableBuilder(
    column: $table.ultimaEn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SincronizacionesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SincronizacionesTable> {
  $$SincronizacionesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get recurso =>
      $composableBuilder(column: $table.recurso, builder: (column) => column);

  GeneratedColumn<DateTime> get ultimaEn =>
      $composableBuilder(column: $table.ultimaEn, builder: (column) => column);
}

class $$SincronizacionesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SincronizacionesTable,
          FilaSincronizacion,
          $$SincronizacionesTableFilterComposer,
          $$SincronizacionesTableOrderingComposer,
          $$SincronizacionesTableAnnotationComposer,
          $$SincronizacionesTableCreateCompanionBuilder,
          $$SincronizacionesTableUpdateCompanionBuilder,
          (
            FilaSincronizacion,
            BaseReferences<
              _$AppDatabase,
              $SincronizacionesTable,
              FilaSincronizacion
            >,
          ),
          FilaSincronizacion,
          PrefetchHooks Function()
        > {
  $$SincronizacionesTableTableManager(
    _$AppDatabase db,
    $SincronizacionesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SincronizacionesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SincronizacionesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SincronizacionesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> recurso = const Value.absent(),
                Value<DateTime> ultimaEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SincronizacionesCompanion(
                recurso: recurso,
                ultimaEn: ultimaEn,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String recurso,
                required DateTime ultimaEn,
                Value<int> rowid = const Value.absent(),
              }) => SincronizacionesCompanion.insert(
                recurso: recurso,
                ultimaEn: ultimaEn,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SincronizacionesTable, FilaSincronizacion>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $SincronizacionesTable,
                    FilaSincronizacion
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SincronizacionesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SincronizacionesTable,
      FilaSincronizacion,
      $$SincronizacionesTableFilterComposer,
      $$SincronizacionesTableOrderingComposer,
      $$SincronizacionesTableAnnotationComposer,
      $$SincronizacionesTableCreateCompanionBuilder,
      $$SincronizacionesTableUpdateCompanionBuilder,
      (
        FilaSincronizacion,
        BaseReferences<
          _$AppDatabase,
          $SincronizacionesTable,
          FilaSincronizacion
        >,
      ),
      FilaSincronizacion,
      PrefetchHooks Function()
    >;
typedef $$VehiculosTableCreateCompanionBuilder = VehiculosCompanion Function({
  required String id,
  required String matricula,
  required String marca,
  required String modelo,
  required double peso,
  required double capacidad,
  required String empresaId,
  Value<int> rowid,
});
typedef $$VehiculosTableUpdateCompanionBuilder = VehiculosCompanion Function({
  Value<String> id,
  Value<String> matricula,
  Value<String> marca,
  Value<String> modelo,
  Value<double> peso,
  Value<double> capacidad,
  Value<String> empresaId,
  Value<int> rowid,
});

class $$VehiculosTableFilterComposer
    extends Composer<_$AppDatabase, $VehiculosTable> {
  $$VehiculosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get matricula => $composableBuilder(
    column: $table.matricula,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get marca => $composableBuilder(
    column: $table.marca,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modelo => $composableBuilder(
    column: $table.modelo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get peso => $composableBuilder(
    column: $table.peso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get capacidad => $composableBuilder(
    column: $table.capacidad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get empresaId => $composableBuilder(
    column: $table.empresaId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VehiculosTableOrderingComposer
    extends Composer<_$AppDatabase, $VehiculosTable> {
  $$VehiculosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get matricula => $composableBuilder(
    column: $table.matricula,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get marca => $composableBuilder(
    column: $table.marca,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modelo => $composableBuilder(
    column: $table.modelo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get peso => $composableBuilder(
    column: $table.peso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get capacidad => $composableBuilder(
    column: $table.capacidad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get empresaId => $composableBuilder(
    column: $table.empresaId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VehiculosTableAnnotationComposer
    extends Composer<_$AppDatabase, $VehiculosTable> {
  $$VehiculosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get matricula =>
      $composableBuilder(column: $table.matricula, builder: (column) => column);

  GeneratedColumn<String> get marca =>
      $composableBuilder(column: $table.marca, builder: (column) => column);

  GeneratedColumn<String> get modelo =>
      $composableBuilder(column: $table.modelo, builder: (column) => column);

  GeneratedColumn<double> get peso =>
      $composableBuilder(column: $table.peso, builder: (column) => column);

  GeneratedColumn<double> get capacidad =>
      $composableBuilder(column: $table.capacidad, builder: (column) => column);

  GeneratedColumn<String> get empresaId =>
      $composableBuilder(column: $table.empresaId, builder: (column) => column);
}

class $$VehiculosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VehiculosTable,
          FilaVehiculo,
          $$VehiculosTableFilterComposer,
          $$VehiculosTableOrderingComposer,
          $$VehiculosTableAnnotationComposer,
          $$VehiculosTableCreateCompanionBuilder,
          $$VehiculosTableUpdateCompanionBuilder,
          (
            FilaVehiculo,
            BaseReferences<_$AppDatabase, $VehiculosTable, FilaVehiculo>,
          ),
          FilaVehiculo,
          PrefetchHooks Function()
        > {
  $$VehiculosTableTableManager(_$AppDatabase db, $VehiculosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VehiculosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VehiculosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VehiculosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> matricula = const Value.absent(),
                Value<String> marca = const Value.absent(),
                Value<String> modelo = const Value.absent(),
                Value<double> peso = const Value.absent(),
                Value<double> capacidad = const Value.absent(),
                Value<String> empresaId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehiculosCompanion(
                id: id,
                matricula: matricula,
                marca: marca,
                modelo: modelo,
                peso: peso,
                capacidad: capacidad,
                empresaId: empresaId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String matricula,
                required String marca,
                required String modelo,
                required double peso,
                required double capacidad,
                required String empresaId,
                Value<int> rowid = const Value.absent(),
              }) => VehiculosCompanion.insert(
                id: id,
                matricula: matricula,
                marca: marca,
                modelo: modelo,
                peso: peso,
                capacidad: capacidad,
                empresaId: empresaId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VehiculosTable, FilaVehiculo>(table),
                  BaseReferences<_$AppDatabase, $VehiculosTable, FilaVehiculo>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VehiculosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VehiculosTable,
      FilaVehiculo,
      $$VehiculosTableFilterComposer,
      $$VehiculosTableOrderingComposer,
      $$VehiculosTableAnnotationComposer,
      $$VehiculosTableCreateCompanionBuilder,
      $$VehiculosTableUpdateCompanionBuilder,
      (
        FilaVehiculo,
        BaseReferences<_$AppDatabase, $VehiculosTable, FilaVehiculo>,
      ),
      FilaVehiculo,
      PrefetchHooks Function()
    >;
typedef $$EventosTableCreateCompanionBuilder = EventosCompanion Function({
  required String id,
  required String guiaId,
  required TipoEvento tipo,
  required DateTime timestamp,
  Value<double?> peso,
  Value<String?> descripcion,
  Value<double?> latitud,
  Value<double?> longitud,
  Value<int> cantidadFotos,
  Value<bool?> autogenerado,
  required EstadoEnvioEvento estadoEnvio,
  Value<String?> codigoRechazo,
  required int orden,
  Value<int> intentos,
  required String choferCi,
  Value<int> rowid,
});
typedef $$EventosTableUpdateCompanionBuilder = EventosCompanion Function({
  Value<String> id,
  Value<String> guiaId,
  Value<TipoEvento> tipo,
  Value<DateTime> timestamp,
  Value<double?> peso,
  Value<String?> descripcion,
  Value<double?> latitud,
  Value<double?> longitud,
  Value<int> cantidadFotos,
  Value<bool?> autogenerado,
  Value<EstadoEnvioEvento> estadoEnvio,
  Value<String?> codigoRechazo,
  Value<int> orden,
  Value<int> intentos,
  Value<String> choferCi,
  Value<int> rowid,
});

class $$EventosTableFilterComposer
    extends Composer<_$AppDatabase, $EventosTable> {
  $$EventosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get guiaId => $composableBuilder(
    column: $table.guiaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TipoEvento, TipoEvento, String> get tipo =>
      $composableBuilder(
        column: $table.tipo,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get peso => $composableBuilder(
    column: $table.peso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitud => $composableBuilder(
    column: $table.latitud,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitud => $composableBuilder(
    column: $table.longitud,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cantidadFotos => $composableBuilder(
    column: $table.cantidadFotos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get autogenerado => $composableBuilder(
    column: $table.autogenerado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<EstadoEnvioEvento, EstadoEnvioEvento, String>
  get estadoEnvio => $composableBuilder(
    column: $table.estadoEnvio,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get codigoRechazo => $composableBuilder(
    column: $table.codigoRechazo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intentos => $composableBuilder(
    column: $table.intentos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get choferCi => $composableBuilder(
    column: $table.choferCi,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EventosTableOrderingComposer
    extends Composer<_$AppDatabase, $EventosTable> {
  $$EventosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get guiaId => $composableBuilder(
    column: $table.guiaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get peso => $composableBuilder(
    column: $table.peso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitud => $composableBuilder(
    column: $table.latitud,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitud => $composableBuilder(
    column: $table.longitud,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cantidadFotos => $composableBuilder(
    column: $table.cantidadFotos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get autogenerado => $composableBuilder(
    column: $table.autogenerado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estadoEnvio => $composableBuilder(
    column: $table.estadoEnvio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get codigoRechazo => $composableBuilder(
    column: $table.codigoRechazo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intentos => $composableBuilder(
    column: $table.intentos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get choferCi => $composableBuilder(
    column: $table.choferCi,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EventosTableAnnotationComposer
    extends Composer<_$AppDatabase, $EventosTable> {
  $$EventosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get guiaId =>
      $composableBuilder(column: $table.guiaId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TipoEvento, String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<double> get peso =>
      $composableBuilder(column: $table.peso, builder: (column) => column);

  GeneratedColumn<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => column,
  );

  GeneratedColumn<double> get latitud =>
      $composableBuilder(column: $table.latitud, builder: (column) => column);

  GeneratedColumn<double> get longitud =>
      $composableBuilder(column: $table.longitud, builder: (column) => column);

  GeneratedColumn<int> get cantidadFotos => $composableBuilder(
    column: $table.cantidadFotos,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get autogenerado => $composableBuilder(
    column: $table.autogenerado,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<EstadoEnvioEvento, String> get estadoEnvio =>
      $composableBuilder(
        column: $table.estadoEnvio,
        builder: (column) => column,
      );

  GeneratedColumn<String> get codigoRechazo => $composableBuilder(
    column: $table.codigoRechazo,
    builder: (column) => column,
  );

  GeneratedColumn<int> get orden =>
      $composableBuilder(column: $table.orden, builder: (column) => column);

  GeneratedColumn<int> get intentos =>
      $composableBuilder(column: $table.intentos, builder: (column) => column);

  GeneratedColumn<String> get choferCi =>
      $composableBuilder(column: $table.choferCi, builder: (column) => column);
}

class $$EventosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EventosTable,
          FilaEvento,
          $$EventosTableFilterComposer,
          $$EventosTableOrderingComposer,
          $$EventosTableAnnotationComposer,
          $$EventosTableCreateCompanionBuilder,
          $$EventosTableUpdateCompanionBuilder,
          (
            FilaEvento,
            BaseReferences<_$AppDatabase, $EventosTable, FilaEvento>,
          ),
          FilaEvento,
          PrefetchHooks Function()
        > {
  $$EventosTableTableManager(_$AppDatabase db, $EventosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EventosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EventosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EventosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> guiaId = const Value.absent(),
                Value<TipoEvento> tipo = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<double?> peso = const Value.absent(),
                Value<String?> descripcion = const Value.absent(),
                Value<double?> latitud = const Value.absent(),
                Value<double?> longitud = const Value.absent(),
                Value<int> cantidadFotos = const Value.absent(),
                Value<bool?> autogenerado = const Value.absent(),
                Value<EstadoEnvioEvento> estadoEnvio = const Value.absent(),
                Value<String?> codigoRechazo = const Value.absent(),
                Value<int> orden = const Value.absent(),
                Value<int> intentos = const Value.absent(),
                Value<String> choferCi = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EventosCompanion(
                id: id,
                guiaId: guiaId,
                tipo: tipo,
                timestamp: timestamp,
                peso: peso,
                descripcion: descripcion,
                latitud: latitud,
                longitud: longitud,
                cantidadFotos: cantidadFotos,
                autogenerado: autogenerado,
                estadoEnvio: estadoEnvio,
                codigoRechazo: codigoRechazo,
                orden: orden,
                intentos: intentos,
                choferCi: choferCi,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String guiaId,
                required TipoEvento tipo,
                required DateTime timestamp,
                Value<double?> peso = const Value.absent(),
                Value<String?> descripcion = const Value.absent(),
                Value<double?> latitud = const Value.absent(),
                Value<double?> longitud = const Value.absent(),
                Value<int> cantidadFotos = const Value.absent(),
                Value<bool?> autogenerado = const Value.absent(),
                required EstadoEnvioEvento estadoEnvio,
                Value<String?> codigoRechazo = const Value.absent(),
                required int orden,
                Value<int> intentos = const Value.absent(),
                required String choferCi,
                Value<int> rowid = const Value.absent(),
              }) => EventosCompanion.insert(
                id: id,
                guiaId: guiaId,
                tipo: tipo,
                timestamp: timestamp,
                peso: peso,
                descripcion: descripcion,
                latitud: latitud,
                longitud: longitud,
                cantidadFotos: cantidadFotos,
                autogenerado: autogenerado,
                estadoEnvio: estadoEnvio,
                codigoRechazo: codigoRechazo,
                orden: orden,
                intentos: intentos,
                choferCi: choferCi,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EventosTable, FilaEvento>(table),
                  BaseReferences<_$AppDatabase, $EventosTable, FilaEvento>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EventosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EventosTable,
      FilaEvento,
      $$EventosTableFilterComposer,
      $$EventosTableOrderingComposer,
      $$EventosTableAnnotationComposer,
      $$EventosTableCreateCompanionBuilder,
      $$EventosTableUpdateCompanionBuilder,
      (FilaEvento, BaseReferences<_$AppDatabase, $EventosTable, FilaEvento>),
      FilaEvento,
      PrefetchHooks Function()
    >;
typedef $$FotosEventoTableCreateCompanionBuilder =
    FotosEventoCompanion Function({
      required String eventoId,
      required int posicion,
      required String ruta,
      Value<int> rowid,
    });
typedef $$FotosEventoTableUpdateCompanionBuilder =
    FotosEventoCompanion Function({
      Value<String> eventoId,
      Value<int> posicion,
      Value<String> ruta,
      Value<int> rowid,
    });

class $$FotosEventoTableFilterComposer
    extends Composer<_$AppDatabase, $FotosEventoTable> {
  $$FotosEventoTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get eventoId => $composableBuilder(
    column: $table.eventoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get posicion => $composableBuilder(
    column: $table.posicion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ruta => $composableBuilder(
    column: $table.ruta,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FotosEventoTableOrderingComposer
    extends Composer<_$AppDatabase, $FotosEventoTable> {
  $$FotosEventoTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get eventoId => $composableBuilder(
    column: $table.eventoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get posicion => $composableBuilder(
    column: $table.posicion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ruta => $composableBuilder(
    column: $table.ruta,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FotosEventoTableAnnotationComposer
    extends Composer<_$AppDatabase, $FotosEventoTable> {
  $$FotosEventoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get eventoId =>
      $composableBuilder(column: $table.eventoId, builder: (column) => column);

  GeneratedColumn<int> get posicion =>
      $composableBuilder(column: $table.posicion, builder: (column) => column);

  GeneratedColumn<String> get ruta =>
      $composableBuilder(column: $table.ruta, builder: (column) => column);
}

class $$FotosEventoTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FotosEventoTable,
          FilaFotoEvento,
          $$FotosEventoTableFilterComposer,
          $$FotosEventoTableOrderingComposer,
          $$FotosEventoTableAnnotationComposer,
          $$FotosEventoTableCreateCompanionBuilder,
          $$FotosEventoTableUpdateCompanionBuilder,
          (
            FilaFotoEvento,
            BaseReferences<_$AppDatabase, $FotosEventoTable, FilaFotoEvento>,
          ),
          FilaFotoEvento,
          PrefetchHooks Function()
        > {
  $$FotosEventoTableTableManager(_$AppDatabase db, $FotosEventoTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FotosEventoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FotosEventoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FotosEventoTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> eventoId = const Value.absent(),
                Value<int> posicion = const Value.absent(),
                Value<String> ruta = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FotosEventoCompanion(
                eventoId: eventoId,
                posicion: posicion,
                ruta: ruta,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String eventoId,
                required int posicion,
                required String ruta,
                Value<int> rowid = const Value.absent(),
              }) => FotosEventoCompanion.insert(
                eventoId: eventoId,
                posicion: posicion,
                ruta: ruta,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FotosEventoTable, FilaFotoEvento>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $FotosEventoTable,
                    FilaFotoEvento
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FotosEventoTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FotosEventoTable,
      FilaFotoEvento,
      $$FotosEventoTableFilterComposer,
      $$FotosEventoTableOrderingComposer,
      $$FotosEventoTableAnnotationComposer,
      $$FotosEventoTableCreateCompanionBuilder,
      $$FotosEventoTableUpdateCompanionBuilder,
      (
        FilaFotoEvento,
        BaseReferences<_$AppDatabase, $FotosEventoTable, FilaFotoEvento>,
      ),
      FilaFotoEvento,
      PrefetchHooks Function()
    >;
typedef $$RutasGuiaTableCreateCompanionBuilder = RutasGuiaCompanion Function({
  required String guiaId,
  Value<String?> polilinea,
  Value<double?> distanciaKm,
  Value<int?> duracionSegundos,
  Value<int> rowid,
});
typedef $$RutasGuiaTableUpdateCompanionBuilder = RutasGuiaCompanion Function({
  Value<String> guiaId,
  Value<String?> polilinea,
  Value<double?> distanciaKm,
  Value<int?> duracionSegundos,
  Value<int> rowid,
});

class $$RutasGuiaTableFilterComposer
    extends Composer<_$AppDatabase, $RutasGuiaTable> {
  $$RutasGuiaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get guiaId => $composableBuilder(
    column: $table.guiaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get polilinea => $composableBuilder(
    column: $table.polilinea,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get distanciaKm => $composableBuilder(
    column: $table.distanciaKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get duracionSegundos => $composableBuilder(
    column: $table.duracionSegundos,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RutasGuiaTableOrderingComposer
    extends Composer<_$AppDatabase, $RutasGuiaTable> {
  $$RutasGuiaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get guiaId => $composableBuilder(
    column: $table.guiaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get polilinea => $composableBuilder(
    column: $table.polilinea,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get distanciaKm => $composableBuilder(
    column: $table.distanciaKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get duracionSegundos => $composableBuilder(
    column: $table.duracionSegundos,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RutasGuiaTableAnnotationComposer
    extends Composer<_$AppDatabase, $RutasGuiaTable> {
  $$RutasGuiaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get guiaId =>
      $composableBuilder(column: $table.guiaId, builder: (column) => column);

  GeneratedColumn<String> get polilinea =>
      $composableBuilder(column: $table.polilinea, builder: (column) => column);

  GeneratedColumn<double> get distanciaKm => $composableBuilder(
    column: $table.distanciaKm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get duracionSegundos => $composableBuilder(
    column: $table.duracionSegundos,
    builder: (column) => column,
  );
}

class $$RutasGuiaTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RutasGuiaTable,
          FilaRutaGuia,
          $$RutasGuiaTableFilterComposer,
          $$RutasGuiaTableOrderingComposer,
          $$RutasGuiaTableAnnotationComposer,
          $$RutasGuiaTableCreateCompanionBuilder,
          $$RutasGuiaTableUpdateCompanionBuilder,
          (
            FilaRutaGuia,
            BaseReferences<_$AppDatabase, $RutasGuiaTable, FilaRutaGuia>,
          ),
          FilaRutaGuia,
          PrefetchHooks Function()
        > {
  $$RutasGuiaTableTableManager(_$AppDatabase db, $RutasGuiaTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RutasGuiaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RutasGuiaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RutasGuiaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> guiaId = const Value.absent(),
                Value<String?> polilinea = const Value.absent(),
                Value<double?> distanciaKm = const Value.absent(),
                Value<int?> duracionSegundos = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RutasGuiaCompanion(
                guiaId: guiaId,
                polilinea: polilinea,
                distanciaKm: distanciaKm,
                duracionSegundos: duracionSegundos,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String guiaId,
                Value<String?> polilinea = const Value.absent(),
                Value<double?> distanciaKm = const Value.absent(),
                Value<int?> duracionSegundos = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RutasGuiaCompanion.insert(
                guiaId: guiaId,
                polilinea: polilinea,
                distanciaKm: distanciaKm,
                duracionSegundos: duracionSegundos,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RutasGuiaTable, FilaRutaGuia>(table),
                  BaseReferences<_$AppDatabase, $RutasGuiaTable, FilaRutaGuia>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RutasGuiaTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RutasGuiaTable,
      FilaRutaGuia,
      $$RutasGuiaTableFilterComposer,
      $$RutasGuiaTableOrderingComposer,
      $$RutasGuiaTableAnnotationComposer,
      $$RutasGuiaTableCreateCompanionBuilder,
      $$RutasGuiaTableUpdateCompanionBuilder,
      (
        FilaRutaGuia,
        BaseReferences<_$AppDatabase, $RutasGuiaTable, FilaRutaGuia>,
      ),
      FilaRutaGuia,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$GuiasTableTableManager get guias =>
      $$GuiasTableTableManager(_db, _db.guias);
  $$EmpresasTableTableManager get empresas =>
      $$EmpresasTableTableManager(_db, _db.empresas);
  $$SincronizacionesTableTableManager get sincronizaciones =>
      $$SincronizacionesTableTableManager(_db, _db.sincronizaciones);
  $$VehiculosTableTableManager get vehiculos =>
      $$VehiculosTableTableManager(_db, _db.vehiculos);
  $$EventosTableTableManager get eventos =>
      $$EventosTableTableManager(_db, _db.eventos);
  $$FotosEventoTableTableManager get fotosEvento =>
      $$FotosEventoTableTableManager(_db, _db.fotosEvento);
  $$RutasGuiaTableTableManager get rutasGuia =>
      $$RutasGuiaTableTableManager(_db, _db.rutasGuia);
}

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Single [AppDatabase] instance for the whole app.

@ProviderFor(appDatabase)
final appDatabaseProvider = AppDatabaseProvider._();

/// Single [AppDatabase] instance for the whole app.

final class AppDatabaseProvider
    extends $FunctionalProvider<AppDatabase, AppDatabase, AppDatabase>
    with $Provider<AppDatabase> {
  /// Single [AppDatabase] instance for the whole app.
  AppDatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appDatabaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appDatabaseHash();

  @$internal
  @override
  $ProviderElement<AppDatabase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppDatabase create(Ref ref) {
    return appDatabase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppDatabase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppDatabase>(value),
    );
  }
}

String _$appDatabaseHash() => r'59cce38d45eeaba199eddd097d8e149d66f9f3e1';
