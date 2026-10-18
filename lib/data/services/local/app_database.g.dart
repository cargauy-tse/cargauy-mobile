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

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $GuiasTable guias = $GuiasTable(this);
  late final $EmpresasTable empresas = $EmpresasTable(this);
  late final $SincronizacionesTable sincronizaciones = $SincronizacionesTable(
    this,
  );
  late final $VehiculosTable vehiculos = $VehiculosTable(this);
  late final GuiasDao guiasDao = GuiasDao(this as AppDatabase);
  late final EmpresasDao empresasDao = EmpresasDao(this as AppDatabase);
  late final VehiculosDao vehiculosDao = VehiculosDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    guias,
    empresas,
    sincronizaciones,
    vehiculos,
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
