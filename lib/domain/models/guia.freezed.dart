// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'guia.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Guia {

 String get id; String get empresaId;/// `null` si el chofer ya no trabaja para la empresa: sus guías siguen
/// apareciendo, pero la empresa no está en `/empresas/mias`.
 String? get empresaNombre; Rubro get rubroCliente; TipoCarga get tipoCarga;/// En kg.
 double get pesoCarga;/// Día del viaje, a medianoche en hora local.
 DateTime get fecha; String get origen; String get destino; Coordenada get ubicacionOrigen; Coordenada get ubicacionDestino; EstadoGuia get estado; String? get vehiculoId; String? get choferId; DateTime get creado;
/// Create a copy of Guia
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GuiaCopyWith<Guia> get copyWith => _$GuiaCopyWithImpl<Guia>(this as Guia, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Guia;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Guia&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.empresaId, _this.empresaId) || other.empresaId == _this.empresaId)&&(identical(other.empresaNombre, _this.empresaNombre) || other.empresaNombre == _this.empresaNombre)&&(identical(other.rubroCliente, _this.rubroCliente) || other.rubroCliente == _this.rubroCliente)&&(identical(other.tipoCarga, _this.tipoCarga) || other.tipoCarga == _this.tipoCarga)&&(identical(other.pesoCarga, _this.pesoCarga) || other.pesoCarga == _this.pesoCarga)&&(identical(other.fecha, _this.fecha) || other.fecha == _this.fecha)&&(identical(other.origen, _this.origen) || other.origen == _this.origen)&&(identical(other.destino, _this.destino) || other.destino == _this.destino)&&(identical(other.ubicacionOrigen, _this.ubicacionOrigen) || other.ubicacionOrigen == _this.ubicacionOrigen)&&(identical(other.ubicacionDestino, _this.ubicacionDestino) || other.ubicacionDestino == _this.ubicacionDestino)&&(identical(other.estado, _this.estado) || other.estado == _this.estado)&&(identical(other.vehiculoId, _this.vehiculoId) || other.vehiculoId == _this.vehiculoId)&&(identical(other.choferId, _this.choferId) || other.choferId == _this.choferId)&&(identical(other.creado, _this.creado) || other.creado == _this.creado));
}


@override
int get hashCode {
  final _this = this as Guia;
  return Object.hash(runtimeType,_this.id,_this.empresaId,_this.empresaNombre,_this.rubroCliente,_this.tipoCarga,_this.pesoCarga,_this.fecha,_this.origen,_this.destino,_this.ubicacionOrigen,_this.ubicacionDestino,_this.estado,_this.vehiculoId,_this.choferId,_this.creado);
}

@override
String toString() {
  final _this = this as Guia;
  return 'Guia(id: ${_this.id}, empresaId: ${_this.empresaId}, empresaNombre: ${_this.empresaNombre}, rubroCliente: ${_this.rubroCliente}, tipoCarga: ${_this.tipoCarga}, pesoCarga: ${_this.pesoCarga}, fecha: ${_this.fecha}, origen: ${_this.origen}, destino: ${_this.destino}, ubicacionOrigen: ${_this.ubicacionOrigen}, ubicacionDestino: ${_this.ubicacionDestino}, estado: ${_this.estado}, vehiculoId: ${_this.vehiculoId}, choferId: ${_this.choferId}, creado: ${_this.creado})';
}


}

/// @nodoc
abstract mixin class $GuiaCopyWith<$Res>  {
  factory $GuiaCopyWith(Guia value, $Res Function(Guia) _then) = _$GuiaCopyWithImpl;
@useResult
$Res call({
 String id, String empresaId, String? empresaNombre, Rubro rubroCliente, TipoCarga tipoCarga, double pesoCarga, DateTime fecha, String origen, String destino, Coordenada ubicacionOrigen, Coordenada ubicacionDestino, EstadoGuia estado, String? vehiculoId, String? choferId, DateTime creado
});


$CoordenadaCopyWith<$Res> get ubicacionOrigen;$CoordenadaCopyWith<$Res> get ubicacionDestino;

}
/// @nodoc
class _$GuiaCopyWithImpl<$Res>
    implements $GuiaCopyWith<$Res> {
  _$GuiaCopyWithImpl(this._self, this._then);

  final Guia _self;
  final $Res Function(Guia) _then;

/// Create a copy of Guia
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? empresaId = null,Object? empresaNombre = freezed,Object? rubroCliente = null,Object? tipoCarga = null,Object? pesoCarga = null,Object? fecha = null,Object? origen = null,Object? destino = null,Object? ubicacionOrigen = null,Object? ubicacionDestino = null,Object? estado = null,Object? vehiculoId = freezed,Object? choferId = freezed,Object? creado = null,}) {
  return _then(Guia(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,empresaId: null == empresaId ? _self.empresaId : empresaId // ignore: cast_nullable_to_non_nullable
as String,empresaNombre: freezed == empresaNombre ? _self.empresaNombre : empresaNombre // ignore: cast_nullable_to_non_nullable
as String?,rubroCliente: null == rubroCliente ? _self.rubroCliente : rubroCliente // ignore: cast_nullable_to_non_nullable
as Rubro,tipoCarga: null == tipoCarga ? _self.tipoCarga : tipoCarga // ignore: cast_nullable_to_non_nullable
as TipoCarga,pesoCarga: null == pesoCarga ? _self.pesoCarga : pesoCarga // ignore: cast_nullable_to_non_nullable
as double,fecha: null == fecha ? _self.fecha : fecha // ignore: cast_nullable_to_non_nullable
as DateTime,origen: null == origen ? _self.origen : origen // ignore: cast_nullable_to_non_nullable
as String,destino: null == destino ? _self.destino : destino // ignore: cast_nullable_to_non_nullable
as String,ubicacionOrigen: null == ubicacionOrigen ? _self.ubicacionOrigen : ubicacionOrigen // ignore: cast_nullable_to_non_nullable
as Coordenada,ubicacionDestino: null == ubicacionDestino ? _self.ubicacionDestino : ubicacionDestino // ignore: cast_nullable_to_non_nullable
as Coordenada,estado: null == estado ? _self.estado : estado // ignore: cast_nullable_to_non_nullable
as EstadoGuia,vehiculoId: freezed == vehiculoId ? _self.vehiculoId : vehiculoId // ignore: cast_nullable_to_non_nullable
as String?,choferId: freezed == choferId ? _self.choferId : choferId // ignore: cast_nullable_to_non_nullable
as String?,creado: null == creado ? _self.creado : creado // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of Guia
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoordenadaCopyWith<$Res> get ubicacionOrigen {
  
  return $CoordenadaCopyWith<$Res>(_self.ubicacionOrigen, (value) {
    return _then(_self.copyWith(ubicacionOrigen: value));
  });
}/// Create a copy of Guia
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoordenadaCopyWith<$Res> get ubicacionDestino {
  
  return $CoordenadaCopyWith<$Res>(_self.ubicacionDestino, (value) {
    return _then(_self.copyWith(ubicacionDestino: value));
  });
}
}


/// Adds pattern-matching-related methods to [Guia].
extension GuiaPatterns on Guia {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Guia value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Guia() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Guia value)  $default,){
final _that = this;
switch (_that) {
case _Guia():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Guia value)?  $default,){
final _that = this;
switch (_that) {
case _Guia() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String empresaId,  String? empresaNombre,  Rubro rubroCliente,  TipoCarga tipoCarga,  double pesoCarga,  DateTime fecha,  String origen,  String destino,  Coordenada ubicacionOrigen,  Coordenada ubicacionDestino,  EstadoGuia estado,  String? vehiculoId,  String? choferId,  DateTime creado)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Guia() when $default != null:
return $default(_that.id,_that.empresaId,_that.empresaNombre,_that.rubroCliente,_that.tipoCarga,_that.pesoCarga,_that.fecha,_that.origen,_that.destino,_that.ubicacionOrigen,_that.ubicacionDestino,_that.estado,_that.vehiculoId,_that.choferId,_that.creado);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String empresaId,  String? empresaNombre,  Rubro rubroCliente,  TipoCarga tipoCarga,  double pesoCarga,  DateTime fecha,  String origen,  String destino,  Coordenada ubicacionOrigen,  Coordenada ubicacionDestino,  EstadoGuia estado,  String? vehiculoId,  String? choferId,  DateTime creado)  $default,) {final _that = this;
switch (_that) {
case _Guia():
return $default(_that.id,_that.empresaId,_that.empresaNombre,_that.rubroCliente,_that.tipoCarga,_that.pesoCarga,_that.fecha,_that.origen,_that.destino,_that.ubicacionOrigen,_that.ubicacionDestino,_that.estado,_that.vehiculoId,_that.choferId,_that.creado);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String empresaId,  String? empresaNombre,  Rubro rubroCliente,  TipoCarga tipoCarga,  double pesoCarga,  DateTime fecha,  String origen,  String destino,  Coordenada ubicacionOrigen,  Coordenada ubicacionDestino,  EstadoGuia estado,  String? vehiculoId,  String? choferId,  DateTime creado)?  $default,) {final _that = this;
switch (_that) {
case _Guia() when $default != null:
return $default(_that.id,_that.empresaId,_that.empresaNombre,_that.rubroCliente,_that.tipoCarga,_that.pesoCarga,_that.fecha,_that.origen,_that.destino,_that.ubicacionOrigen,_that.ubicacionDestino,_that.estado,_that.vehiculoId,_that.choferId,_that.creado);case _:
  return null;

}
}

}

/// @nodoc


class _Guia implements Guia {
  const _Guia({required this.id, required this.empresaId, this.empresaNombre, required this.rubroCliente, required this.tipoCarga, required this.pesoCarga, required this.fecha, required this.origen, required this.destino, required this.ubicacionOrigen, required this.ubicacionDestino, required this.estado, this.vehiculoId, this.choferId, required this.creado});
  

@override final  String id;
@override final  String empresaId;
/// `null` si el chofer ya no trabaja para la empresa: sus guías siguen
/// apareciendo, pero la empresa no está en `/empresas/mias`.
@override final  String? empresaNombre;
@override final  Rubro rubroCliente;
@override final  TipoCarga tipoCarga;
/// En kg.
@override final  double pesoCarga;
/// Día del viaje, a medianoche en hora local.
@override final  DateTime fecha;
@override final  String origen;
@override final  String destino;
@override final  Coordenada ubicacionOrigen;
@override final  Coordenada ubicacionDestino;
@override final  EstadoGuia estado;
@override final  String? vehiculoId;
@override final  String? choferId;
@override final  DateTime creado;

/// Create a copy of Guia
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GuiaCopyWith<_Guia> get copyWith => __$GuiaCopyWithImpl<_Guia>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Guia&&(identical(other.id, id) || other.id == id)&&(identical(other.empresaId, empresaId) || other.empresaId == empresaId)&&(identical(other.empresaNombre, empresaNombre) || other.empresaNombre == empresaNombre)&&(identical(other.rubroCliente, rubroCliente) || other.rubroCliente == rubroCliente)&&(identical(other.tipoCarga, tipoCarga) || other.tipoCarga == tipoCarga)&&(identical(other.pesoCarga, pesoCarga) || other.pesoCarga == pesoCarga)&&(identical(other.fecha, fecha) || other.fecha == fecha)&&(identical(other.origen, origen) || other.origen == origen)&&(identical(other.destino, destino) || other.destino == destino)&&(identical(other.ubicacionOrigen, ubicacionOrigen) || other.ubicacionOrigen == ubicacionOrigen)&&(identical(other.ubicacionDestino, ubicacionDestino) || other.ubicacionDestino == ubicacionDestino)&&(identical(other.estado, estado) || other.estado == estado)&&(identical(other.vehiculoId, vehiculoId) || other.vehiculoId == vehiculoId)&&(identical(other.choferId, choferId) || other.choferId == choferId)&&(identical(other.creado, creado) || other.creado == creado));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,empresaId,empresaNombre,rubroCliente,tipoCarga,pesoCarga,fecha,origen,destino,ubicacionOrigen,ubicacionDestino,estado,vehiculoId,choferId,creado);
}

@override
String toString() {
    return 'Guia(id: $id, empresaId: $empresaId, empresaNombre: $empresaNombre, rubroCliente: $rubroCliente, tipoCarga: $tipoCarga, pesoCarga: $pesoCarga, fecha: $fecha, origen: $origen, destino: $destino, ubicacionOrigen: $ubicacionOrigen, ubicacionDestino: $ubicacionDestino, estado: $estado, vehiculoId: $vehiculoId, choferId: $choferId, creado: $creado)';
}


}

/// @nodoc
abstract mixin class _$GuiaCopyWith<$Res> implements $GuiaCopyWith<$Res> {
  factory _$GuiaCopyWith(_Guia value, $Res Function(_Guia) _then) = __$GuiaCopyWithImpl;
@override @useResult
$Res call({
 String id, String empresaId, String? empresaNombre, Rubro rubroCliente, TipoCarga tipoCarga, double pesoCarga, DateTime fecha, String origen, String destino, Coordenada ubicacionOrigen, Coordenada ubicacionDestino, EstadoGuia estado, String? vehiculoId, String? choferId, DateTime creado
});


@override $CoordenadaCopyWith<$Res> get ubicacionOrigen;@override $CoordenadaCopyWith<$Res> get ubicacionDestino;

}
/// @nodoc
class __$GuiaCopyWithImpl<$Res>
    implements _$GuiaCopyWith<$Res> {
  __$GuiaCopyWithImpl(this._self, this._then);

  final _Guia _self;
  final $Res Function(_Guia) _then;

/// Create a copy of Guia
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? empresaId = null,Object? empresaNombre = freezed,Object? rubroCliente = null,Object? tipoCarga = null,Object? pesoCarga = null,Object? fecha = null,Object? origen = null,Object? destino = null,Object? ubicacionOrigen = null,Object? ubicacionDestino = null,Object? estado = null,Object? vehiculoId = freezed,Object? choferId = freezed,Object? creado = null,}) {
  return _then(_Guia(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,empresaId: null == empresaId ? _self.empresaId : empresaId // ignore: cast_nullable_to_non_nullable
as String,empresaNombre: freezed == empresaNombre ? _self.empresaNombre : empresaNombre // ignore: cast_nullable_to_non_nullable
as String?,rubroCliente: null == rubroCliente ? _self.rubroCliente : rubroCliente // ignore: cast_nullable_to_non_nullable
as Rubro,tipoCarga: null == tipoCarga ? _self.tipoCarga : tipoCarga // ignore: cast_nullable_to_non_nullable
as TipoCarga,pesoCarga: null == pesoCarga ? _self.pesoCarga : pesoCarga // ignore: cast_nullable_to_non_nullable
as double,fecha: null == fecha ? _self.fecha : fecha // ignore: cast_nullable_to_non_nullable
as DateTime,origen: null == origen ? _self.origen : origen // ignore: cast_nullable_to_non_nullable
as String,destino: null == destino ? _self.destino : destino // ignore: cast_nullable_to_non_nullable
as String,ubicacionOrigen: null == ubicacionOrigen ? _self.ubicacionOrigen : ubicacionOrigen // ignore: cast_nullable_to_non_nullable
as Coordenada,ubicacionDestino: null == ubicacionDestino ? _self.ubicacionDestino : ubicacionDestino // ignore: cast_nullable_to_non_nullable
as Coordenada,estado: null == estado ? _self.estado : estado // ignore: cast_nullable_to_non_nullable
as EstadoGuia,vehiculoId: freezed == vehiculoId ? _self.vehiculoId : vehiculoId // ignore: cast_nullable_to_non_nullable
as String?,choferId: freezed == choferId ? _self.choferId : choferId // ignore: cast_nullable_to_non_nullable
as String?,creado: null == creado ? _self.creado : creado // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of Guia
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoordenadaCopyWith<$Res> get ubicacionOrigen {
  
  return $CoordenadaCopyWith<$Res>(_self.ubicacionOrigen, (value) {
    return _then(_self.copyWith(ubicacionOrigen: value));
  });
}/// Create a copy of Guia
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoordenadaCopyWith<$Res> get ubicacionDestino {
  
  return $CoordenadaCopyWith<$Res>(_self.ubicacionDestino, (value) {
    return _then(_self.copyWith(ubicacionDestino: value));
  });
}
}

// dart format on
