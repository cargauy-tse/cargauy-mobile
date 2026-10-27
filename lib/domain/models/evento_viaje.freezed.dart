// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'evento_viaje.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EventoViaje {

 String get id; String get guiaId; TipoEvento get tipo;/// Según el reloj del dispositivo que lo registró.
 DateTime get timestamp;/// En kg; solo en carga y descarga.
 double? get peso;/// Solo en incidentes.
 String? get descripcion; int get cantidadFotos;/// Solo en el fin: `true` si lo cerró el sistema.
 bool? get autogenerado;/// Dónde ocurrió, según el dispositivo; `null` si no la tenía.
 Coordenada? get ubicacion; EstadoEnvioEvento get estadoEnvio;/// Solo si [estadoEnvio] es [EstadoEnvioEvento.rechazado].
 TipoRechazoEvento? get rechazo;
/// Create a copy of EventoViaje
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventoViajeCopyWith<EventoViaje> get copyWith => _$EventoViajeCopyWithImpl<EventoViaje>(this as EventoViaje, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EventoViaje;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventoViaje&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.guiaId, _this.guiaId) || other.guiaId == _this.guiaId)&&(identical(other.tipo, _this.tipo) || other.tipo == _this.tipo)&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp)&&(identical(other.peso, _this.peso) || other.peso == _this.peso)&&(identical(other.descripcion, _this.descripcion) || other.descripcion == _this.descripcion)&&(identical(other.cantidadFotos, _this.cantidadFotos) || other.cantidadFotos == _this.cantidadFotos)&&(identical(other.autogenerado, _this.autogenerado) || other.autogenerado == _this.autogenerado)&&(identical(other.ubicacion, _this.ubicacion) || other.ubicacion == _this.ubicacion)&&(identical(other.estadoEnvio, _this.estadoEnvio) || other.estadoEnvio == _this.estadoEnvio)&&(identical(other.rechazo, _this.rechazo) || other.rechazo == _this.rechazo));
}


@override
int get hashCode {
  final _this = this as EventoViaje;
  return Object.hash(runtimeType,_this.id,_this.guiaId,_this.tipo,_this.timestamp,_this.peso,_this.descripcion,_this.cantidadFotos,_this.autogenerado,_this.ubicacion,_this.estadoEnvio,_this.rechazo);
}

@override
String toString() {
  final _this = this as EventoViaje;
  return 'EventoViaje(id: ${_this.id}, guiaId: ${_this.guiaId}, tipo: ${_this.tipo}, timestamp: ${_this.timestamp}, peso: ${_this.peso}, descripcion: ${_this.descripcion}, cantidadFotos: ${_this.cantidadFotos}, autogenerado: ${_this.autogenerado}, ubicacion: ${_this.ubicacion}, estadoEnvio: ${_this.estadoEnvio}, rechazo: ${_this.rechazo})';
}


}

/// @nodoc
abstract mixin class $EventoViajeCopyWith<$Res>  {
  factory $EventoViajeCopyWith(EventoViaje value, $Res Function(EventoViaje) _then) = _$EventoViajeCopyWithImpl;
@useResult
$Res call({
 String id, String guiaId, TipoEvento tipo, DateTime timestamp, double? peso, String? descripcion, int cantidadFotos, bool? autogenerado, Coordenada? ubicacion, EstadoEnvioEvento estadoEnvio, TipoRechazoEvento? rechazo
});


$CoordenadaCopyWith<$Res>? get ubicacion;

}
/// @nodoc
class _$EventoViajeCopyWithImpl<$Res>
    implements $EventoViajeCopyWith<$Res> {
  _$EventoViajeCopyWithImpl(this._self, this._then);

  final EventoViaje _self;
  final $Res Function(EventoViaje) _then;

/// Create a copy of EventoViaje
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? guiaId = null,Object? tipo = null,Object? timestamp = null,Object? peso = freezed,Object? descripcion = freezed,Object? cantidadFotos = null,Object? autogenerado = freezed,Object? ubicacion = freezed,Object? estadoEnvio = null,Object? rechazo = freezed,}) {
  return _then(EventoViaje(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,guiaId: null == guiaId ? _self.guiaId : guiaId // ignore: cast_nullable_to_non_nullable
as String,tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as TipoEvento,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,peso: freezed == peso ? _self.peso : peso // ignore: cast_nullable_to_non_nullable
as double?,descripcion: freezed == descripcion ? _self.descripcion : descripcion // ignore: cast_nullable_to_non_nullable
as String?,cantidadFotos: null == cantidadFotos ? _self.cantidadFotos : cantidadFotos // ignore: cast_nullable_to_non_nullable
as int,autogenerado: freezed == autogenerado ? _self.autogenerado : autogenerado // ignore: cast_nullable_to_non_nullable
as bool?,ubicacion: freezed == ubicacion ? _self.ubicacion : ubicacion // ignore: cast_nullable_to_non_nullable
as Coordenada?,estadoEnvio: null == estadoEnvio ? _self.estadoEnvio : estadoEnvio // ignore: cast_nullable_to_non_nullable
as EstadoEnvioEvento,rechazo: freezed == rechazo ? _self.rechazo : rechazo // ignore: cast_nullable_to_non_nullable
as TipoRechazoEvento?,
  ));
}
/// Create a copy of EventoViaje
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoordenadaCopyWith<$Res>? get ubicacion {
    if (_self.ubicacion == null) {
    return null;
  }

  return $CoordenadaCopyWith<$Res>(_self.ubicacion!, (value) {
    return _then(_self.copyWith(ubicacion: value));
  });
}
}


/// Adds pattern-matching-related methods to [EventoViaje].
extension EventoViajePatterns on EventoViaje {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventoViaje value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventoViaje() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventoViaje value)  $default,){
final _that = this;
switch (_that) {
case _EventoViaje():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventoViaje value)?  $default,){
final _that = this;
switch (_that) {
case _EventoViaje() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String guiaId,  TipoEvento tipo,  DateTime timestamp,  double? peso,  String? descripcion,  int cantidadFotos,  bool? autogenerado,  Coordenada? ubicacion,  EstadoEnvioEvento estadoEnvio,  TipoRechazoEvento? rechazo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventoViaje() when $default != null:
return $default(_that.id,_that.guiaId,_that.tipo,_that.timestamp,_that.peso,_that.descripcion,_that.cantidadFotos,_that.autogenerado,_that.ubicacion,_that.estadoEnvio,_that.rechazo);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String guiaId,  TipoEvento tipo,  DateTime timestamp,  double? peso,  String? descripcion,  int cantidadFotos,  bool? autogenerado,  Coordenada? ubicacion,  EstadoEnvioEvento estadoEnvio,  TipoRechazoEvento? rechazo)  $default,) {final _that = this;
switch (_that) {
case _EventoViaje():
return $default(_that.id,_that.guiaId,_that.tipo,_that.timestamp,_that.peso,_that.descripcion,_that.cantidadFotos,_that.autogenerado,_that.ubicacion,_that.estadoEnvio,_that.rechazo);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String guiaId,  TipoEvento tipo,  DateTime timestamp,  double? peso,  String? descripcion,  int cantidadFotos,  bool? autogenerado,  Coordenada? ubicacion,  EstadoEnvioEvento estadoEnvio,  TipoRechazoEvento? rechazo)?  $default,) {final _that = this;
switch (_that) {
case _EventoViaje() when $default != null:
return $default(_that.id,_that.guiaId,_that.tipo,_that.timestamp,_that.peso,_that.descripcion,_that.cantidadFotos,_that.autogenerado,_that.ubicacion,_that.estadoEnvio,_that.rechazo);case _:
  return null;

}
}

}

/// @nodoc


class _EventoViaje implements EventoViaje {
  const _EventoViaje({required this.id, required this.guiaId, required this.tipo, required this.timestamp, this.peso, this.descripcion, this.cantidadFotos = 0, this.autogenerado, this.ubicacion, required this.estadoEnvio, this.rechazo});
  

@override final  String id;
@override final  String guiaId;
@override final  TipoEvento tipo;
/// Según el reloj del dispositivo que lo registró.
@override final  DateTime timestamp;
/// En kg; solo en carga y descarga.
@override final  double? peso;
/// Solo en incidentes.
@override final  String? descripcion;
@override@JsonKey() final  int cantidadFotos;
/// Solo en el fin: `true` si lo cerró el sistema.
@override final  bool? autogenerado;
/// Dónde ocurrió, según el dispositivo; `null` si no la tenía.
@override final  Coordenada? ubicacion;
@override final  EstadoEnvioEvento estadoEnvio;
/// Solo si [estadoEnvio] es [EstadoEnvioEvento.rechazado].
@override final  TipoRechazoEvento? rechazo;

/// Create a copy of EventoViaje
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventoViajeCopyWith<_EventoViaje> get copyWith => __$EventoViajeCopyWithImpl<_EventoViaje>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventoViaje&&(identical(other.id, id) || other.id == id)&&(identical(other.guiaId, guiaId) || other.guiaId == guiaId)&&(identical(other.tipo, tipo) || other.tipo == tipo)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.peso, peso) || other.peso == peso)&&(identical(other.descripcion, descripcion) || other.descripcion == descripcion)&&(identical(other.cantidadFotos, cantidadFotos) || other.cantidadFotos == cantidadFotos)&&(identical(other.autogenerado, autogenerado) || other.autogenerado == autogenerado)&&(identical(other.ubicacion, ubicacion) || other.ubicacion == ubicacion)&&(identical(other.estadoEnvio, estadoEnvio) || other.estadoEnvio == estadoEnvio)&&(identical(other.rechazo, rechazo) || other.rechazo == rechazo));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,guiaId,tipo,timestamp,peso,descripcion,cantidadFotos,autogenerado,ubicacion,estadoEnvio,rechazo);
}

@override
String toString() {
    return 'EventoViaje(id: $id, guiaId: $guiaId, tipo: $tipo, timestamp: $timestamp, peso: $peso, descripcion: $descripcion, cantidadFotos: $cantidadFotos, autogenerado: $autogenerado, ubicacion: $ubicacion, estadoEnvio: $estadoEnvio, rechazo: $rechazo)';
}


}

/// @nodoc
abstract mixin class _$EventoViajeCopyWith<$Res> implements $EventoViajeCopyWith<$Res> {
  factory _$EventoViajeCopyWith(_EventoViaje value, $Res Function(_EventoViaje) _then) = __$EventoViajeCopyWithImpl;
@override @useResult
$Res call({
 String id, String guiaId, TipoEvento tipo, DateTime timestamp, double? peso, String? descripcion, int cantidadFotos, bool? autogenerado, Coordenada? ubicacion, EstadoEnvioEvento estadoEnvio, TipoRechazoEvento? rechazo
});


@override $CoordenadaCopyWith<$Res>? get ubicacion;

}
/// @nodoc
class __$EventoViajeCopyWithImpl<$Res>
    implements _$EventoViajeCopyWith<$Res> {
  __$EventoViajeCopyWithImpl(this._self, this._then);

  final _EventoViaje _self;
  final $Res Function(_EventoViaje) _then;

/// Create a copy of EventoViaje
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? guiaId = null,Object? tipo = null,Object? timestamp = null,Object? peso = freezed,Object? descripcion = freezed,Object? cantidadFotos = null,Object? autogenerado = freezed,Object? ubicacion = freezed,Object? estadoEnvio = null,Object? rechazo = freezed,}) {
  return _then(_EventoViaje(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,guiaId: null == guiaId ? _self.guiaId : guiaId // ignore: cast_nullable_to_non_nullable
as String,tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as TipoEvento,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,peso: freezed == peso ? _self.peso : peso // ignore: cast_nullable_to_non_nullable
as double?,descripcion: freezed == descripcion ? _self.descripcion : descripcion // ignore: cast_nullable_to_non_nullable
as String?,cantidadFotos: null == cantidadFotos ? _self.cantidadFotos : cantidadFotos // ignore: cast_nullable_to_non_nullable
as int,autogenerado: freezed == autogenerado ? _self.autogenerado : autogenerado // ignore: cast_nullable_to_non_nullable
as bool?,ubicacion: freezed == ubicacion ? _self.ubicacion : ubicacion // ignore: cast_nullable_to_non_nullable
as Coordenada?,estadoEnvio: null == estadoEnvio ? _self.estadoEnvio : estadoEnvio // ignore: cast_nullable_to_non_nullable
as EstadoEnvioEvento,rechazo: freezed == rechazo ? _self.rechazo : rechazo // ignore: cast_nullable_to_non_nullable
as TipoRechazoEvento?,
  ));
}

/// Create a copy of EventoViaje
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoordenadaCopyWith<$Res>? get ubicacion {
    if (_self.ubicacion == null) {
    return null;
  }

  return $CoordenadaCopyWith<$Res>(_self.ubicacion!, (value) {
    return _then(_self.copyWith(ubicacion: value));
  });
}
}

// dart format on
