// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'detalle_guia_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DetalleGuiaState {

/// `null` antes de la primera lectura o si la guía ya no está.
 Guia? get guia; bool get guiaLeida;/// `null` mientras no esté en caché.
 Vehiculo? get vehiculo;/// Si ya se leyó el vehículo de la base local.
 bool get vehiculoLeido;/// Error del último intento de traer el vehículo.
 ErrorSincronizacion? get errorVehiculo;/// En orden cronológico, incluidos los que faltan enviar.
 List<EventoViaje> get eventos;/// Id de la guía con el viaje en curso, sea esta u otra.
 String? get guiaEnCursoId; EstadoRuta get ruta;/// Guardando el inicio o el fin (puede esperar unos segundos por la
/// ubicación).
 bool get registrando;
/// Create a copy of DetalleGuiaState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetalleGuiaStateCopyWith<DetalleGuiaState> get copyWith => _$DetalleGuiaStateCopyWithImpl<DetalleGuiaState>(this as DetalleGuiaState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DetalleGuiaState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetalleGuiaState&&(identical(other.guia, _this.guia) || other.guia == _this.guia)&&(identical(other.guiaLeida, _this.guiaLeida) || other.guiaLeida == _this.guiaLeida)&&(identical(other.vehiculo, _this.vehiculo) || other.vehiculo == _this.vehiculo)&&(identical(other.vehiculoLeido, _this.vehiculoLeido) || other.vehiculoLeido == _this.vehiculoLeido)&&(identical(other.errorVehiculo, _this.errorVehiculo) || other.errorVehiculo == _this.errorVehiculo)&&const DeepCollectionEquality().equals(other.eventos, _this.eventos)&&(identical(other.guiaEnCursoId, _this.guiaEnCursoId) || other.guiaEnCursoId == _this.guiaEnCursoId)&&(identical(other.ruta, _this.ruta) || other.ruta == _this.ruta)&&(identical(other.registrando, _this.registrando) || other.registrando == _this.registrando));
}


@override
int get hashCode {
  final _this = this as DetalleGuiaState;
  return Object.hash(runtimeType,_this.guia,_this.guiaLeida,_this.vehiculo,_this.vehiculoLeido,_this.errorVehiculo,const DeepCollectionEquality().hash(_this.eventos),_this.guiaEnCursoId,_this.ruta,_this.registrando);
}

@override
String toString() {
  final _this = this as DetalleGuiaState;
  return 'DetalleGuiaState(guia: ${_this.guia}, guiaLeida: ${_this.guiaLeida}, vehiculo: ${_this.vehiculo}, vehiculoLeido: ${_this.vehiculoLeido}, errorVehiculo: ${_this.errorVehiculo}, eventos: ${_this.eventos}, guiaEnCursoId: ${_this.guiaEnCursoId}, ruta: ${_this.ruta}, registrando: ${_this.registrando})';
}


}

/// @nodoc
abstract mixin class $DetalleGuiaStateCopyWith<$Res>  {
  factory $DetalleGuiaStateCopyWith(DetalleGuiaState value, $Res Function(DetalleGuiaState) _then) = _$DetalleGuiaStateCopyWithImpl;
@useResult
$Res call({
 Guia? guia, bool guiaLeida, Vehiculo? vehiculo, bool vehiculoLeido, ErrorSincronizacion? errorVehiculo, List<EventoViaje> eventos, String? guiaEnCursoId, EstadoRuta ruta, bool registrando
});


$GuiaCopyWith<$Res>? get guia;$VehiculoCopyWith<$Res>? get vehiculo;$EstadoRutaCopyWith<$Res> get ruta;

}
/// @nodoc
class _$DetalleGuiaStateCopyWithImpl<$Res>
    implements $DetalleGuiaStateCopyWith<$Res> {
  _$DetalleGuiaStateCopyWithImpl(this._self, this._then);

  final DetalleGuiaState _self;
  final $Res Function(DetalleGuiaState) _then;

/// Create a copy of DetalleGuiaState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? guia = freezed,Object? guiaLeida = null,Object? vehiculo = freezed,Object? vehiculoLeido = null,Object? errorVehiculo = freezed,Object? eventos = null,Object? guiaEnCursoId = freezed,Object? ruta = null,Object? registrando = null,}) {
  return _then(DetalleGuiaState(
guia: freezed == guia ? _self.guia : guia // ignore: cast_nullable_to_non_nullable
as Guia?,guiaLeida: null == guiaLeida ? _self.guiaLeida : guiaLeida // ignore: cast_nullable_to_non_nullable
as bool,vehiculo: freezed == vehiculo ? _self.vehiculo : vehiculo // ignore: cast_nullable_to_non_nullable
as Vehiculo?,vehiculoLeido: null == vehiculoLeido ? _self.vehiculoLeido : vehiculoLeido // ignore: cast_nullable_to_non_nullable
as bool,errorVehiculo: freezed == errorVehiculo ? _self.errorVehiculo : errorVehiculo // ignore: cast_nullable_to_non_nullable
as ErrorSincronizacion?,eventos: null == eventos ? _self.eventos : eventos // ignore: cast_nullable_to_non_nullable
as List<EventoViaje>,guiaEnCursoId: freezed == guiaEnCursoId ? _self.guiaEnCursoId : guiaEnCursoId // ignore: cast_nullable_to_non_nullable
as String?,ruta: null == ruta ? _self.ruta : ruta // ignore: cast_nullable_to_non_nullable
as EstadoRuta,registrando: null == registrando ? _self.registrando : registrando // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of DetalleGuiaState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GuiaCopyWith<$Res>? get guia {
    if (_self.guia == null) {
    return null;
  }

  return $GuiaCopyWith<$Res>(_self.guia!, (value) {
    return _then(_self.copyWith(guia: value));
  });
}/// Create a copy of DetalleGuiaState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VehiculoCopyWith<$Res>? get vehiculo {
    if (_self.vehiculo == null) {
    return null;
  }

  return $VehiculoCopyWith<$Res>(_self.vehiculo!, (value) {
    return _then(_self.copyWith(vehiculo: value));
  });
}/// Create a copy of DetalleGuiaState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EstadoRutaCopyWith<$Res> get ruta {
  
  return $EstadoRutaCopyWith<$Res>(_self.ruta, (value) {
    return _then(_self.copyWith(ruta: value));
  });
}
}


/// Adds pattern-matching-related methods to [DetalleGuiaState].
extension DetalleGuiaStatePatterns on DetalleGuiaState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DetalleGuiaState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DetalleGuiaState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DetalleGuiaState value)  $default,){
final _that = this;
switch (_that) {
case _DetalleGuiaState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DetalleGuiaState value)?  $default,){
final _that = this;
switch (_that) {
case _DetalleGuiaState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Guia? guia,  bool guiaLeida,  Vehiculo? vehiculo,  bool vehiculoLeido,  ErrorSincronizacion? errorVehiculo,  List<EventoViaje> eventos,  String? guiaEnCursoId,  EstadoRuta ruta,  bool registrando)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DetalleGuiaState() when $default != null:
return $default(_that.guia,_that.guiaLeida,_that.vehiculo,_that.vehiculoLeido,_that.errorVehiculo,_that.eventos,_that.guiaEnCursoId,_that.ruta,_that.registrando);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Guia? guia,  bool guiaLeida,  Vehiculo? vehiculo,  bool vehiculoLeido,  ErrorSincronizacion? errorVehiculo,  List<EventoViaje> eventos,  String? guiaEnCursoId,  EstadoRuta ruta,  bool registrando)  $default,) {final _that = this;
switch (_that) {
case _DetalleGuiaState():
return $default(_that.guia,_that.guiaLeida,_that.vehiculo,_that.vehiculoLeido,_that.errorVehiculo,_that.eventos,_that.guiaEnCursoId,_that.ruta,_that.registrando);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Guia? guia,  bool guiaLeida,  Vehiculo? vehiculo,  bool vehiculoLeido,  ErrorSincronizacion? errorVehiculo,  List<EventoViaje> eventos,  String? guiaEnCursoId,  EstadoRuta ruta,  bool registrando)?  $default,) {final _that = this;
switch (_that) {
case _DetalleGuiaState() when $default != null:
return $default(_that.guia,_that.guiaLeida,_that.vehiculo,_that.vehiculoLeido,_that.errorVehiculo,_that.eventos,_that.guiaEnCursoId,_that.ruta,_that.registrando);case _:
  return null;

}
}

}

/// @nodoc


class _DetalleGuiaState extends DetalleGuiaState {
  const _DetalleGuiaState({this.guia, this.guiaLeida = false, this.vehiculo, this.vehiculoLeido = false, this.errorVehiculo,  List<EventoViaje> eventos = const [], this.guiaEnCursoId, this.ruta = const EstadoRuta.noCacheada(), this.registrando = false}): _eventos = eventos,super._();
  

/// `null` antes de la primera lectura o si la guía ya no está.
@override final  Guia? guia;
@override@JsonKey() final  bool guiaLeida;
/// `null` mientras no esté en caché.
@override final  Vehiculo? vehiculo;
/// Si ya se leyó el vehículo de la base local.
@override@JsonKey() final  bool vehiculoLeido;
/// Error del último intento de traer el vehículo.
@override final  ErrorSincronizacion? errorVehiculo;
/// En orden cronológico, incluidos los que faltan enviar.
 final  List<EventoViaje> _eventos;
/// En orden cronológico, incluidos los que faltan enviar.
@override@JsonKey() List<EventoViaje> get eventos {
  if (_eventos is EqualUnmodifiableListView) return _eventos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_eventos);
}

/// Id de la guía con el viaje en curso, sea esta u otra.
@override final  String? guiaEnCursoId;
@override@JsonKey() final  EstadoRuta ruta;
/// Guardando el inicio o el fin (puede esperar unos segundos por la
/// ubicación).
@override@JsonKey() final  bool registrando;

/// Create a copy of DetalleGuiaState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DetalleGuiaStateCopyWith<_DetalleGuiaState> get copyWith => __$DetalleGuiaStateCopyWithImpl<_DetalleGuiaState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DetalleGuiaState&&(identical(other.guia, guia) || other.guia == guia)&&(identical(other.guiaLeida, guiaLeida) || other.guiaLeida == guiaLeida)&&(identical(other.vehiculo, vehiculo) || other.vehiculo == vehiculo)&&(identical(other.vehiculoLeido, vehiculoLeido) || other.vehiculoLeido == vehiculoLeido)&&(identical(other.errorVehiculo, errorVehiculo) || other.errorVehiculo == errorVehiculo)&&const DeepCollectionEquality().equals(other.eventos, _eventos)&&(identical(other.guiaEnCursoId, guiaEnCursoId) || other.guiaEnCursoId == guiaEnCursoId)&&(identical(other.ruta, ruta) || other.ruta == ruta)&&(identical(other.registrando, registrando) || other.registrando == registrando));
}


@override
int get hashCode {
    return Object.hash(runtimeType,guia,guiaLeida,vehiculo,vehiculoLeido,errorVehiculo,const DeepCollectionEquality().hash(_eventos),guiaEnCursoId,ruta,registrando);
}

@override
String toString() {
    return 'DetalleGuiaState(guia: $guia, guiaLeida: $guiaLeida, vehiculo: $vehiculo, vehiculoLeido: $vehiculoLeido, errorVehiculo: $errorVehiculo, eventos: $eventos, guiaEnCursoId: $guiaEnCursoId, ruta: $ruta, registrando: $registrando)';
}


}

/// @nodoc
abstract mixin class _$DetalleGuiaStateCopyWith<$Res> implements $DetalleGuiaStateCopyWith<$Res> {
  factory _$DetalleGuiaStateCopyWith(_DetalleGuiaState value, $Res Function(_DetalleGuiaState) _then) = __$DetalleGuiaStateCopyWithImpl;
@override @useResult
$Res call({
 Guia? guia, bool guiaLeida, Vehiculo? vehiculo, bool vehiculoLeido, ErrorSincronizacion? errorVehiculo, List<EventoViaje> eventos, String? guiaEnCursoId, EstadoRuta ruta, bool registrando
});


@override $GuiaCopyWith<$Res>? get guia;@override $VehiculoCopyWith<$Res>? get vehiculo;@override $EstadoRutaCopyWith<$Res> get ruta;

}
/// @nodoc
class __$DetalleGuiaStateCopyWithImpl<$Res>
    implements _$DetalleGuiaStateCopyWith<$Res> {
  __$DetalleGuiaStateCopyWithImpl(this._self, this._then);

  final _DetalleGuiaState _self;
  final $Res Function(_DetalleGuiaState) _then;

/// Create a copy of DetalleGuiaState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? guia = freezed,Object? guiaLeida = null,Object? vehiculo = freezed,Object? vehiculoLeido = null,Object? errorVehiculo = freezed,Object? eventos = null,Object? guiaEnCursoId = freezed,Object? ruta = null,Object? registrando = null,}) {
  return _then(_DetalleGuiaState(
guia: freezed == guia ? _self.guia : guia // ignore: cast_nullable_to_non_nullable
as Guia?,guiaLeida: null == guiaLeida ? _self.guiaLeida : guiaLeida // ignore: cast_nullable_to_non_nullable
as bool,vehiculo: freezed == vehiculo ? _self.vehiculo : vehiculo // ignore: cast_nullable_to_non_nullable
as Vehiculo?,vehiculoLeido: null == vehiculoLeido ? _self.vehiculoLeido : vehiculoLeido // ignore: cast_nullable_to_non_nullable
as bool,errorVehiculo: freezed == errorVehiculo ? _self.errorVehiculo : errorVehiculo // ignore: cast_nullable_to_non_nullable
as ErrorSincronizacion?,eventos: null == eventos ? _self._eventos : eventos // ignore: cast_nullable_to_non_nullable
as List<EventoViaje>,guiaEnCursoId: freezed == guiaEnCursoId ? _self.guiaEnCursoId : guiaEnCursoId // ignore: cast_nullable_to_non_nullable
as String?,ruta: null == ruta ? _self.ruta : ruta // ignore: cast_nullable_to_non_nullable
as EstadoRuta,registrando: null == registrando ? _self.registrando : registrando // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of DetalleGuiaState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GuiaCopyWith<$Res>? get guia {
    if (_self.guia == null) {
    return null;
  }

  return $GuiaCopyWith<$Res>(_self.guia!, (value) {
    return _then(_self.copyWith(guia: value));
  });
}/// Create a copy of DetalleGuiaState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VehiculoCopyWith<$Res>? get vehiculo {
    if (_self.vehiculo == null) {
    return null;
  }

  return $VehiculoCopyWith<$Res>(_self.vehiculo!, (value) {
    return _then(_self.copyWith(vehiculo: value));
  });
}/// Create a copy of DetalleGuiaState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EstadoRutaCopyWith<$Res> get ruta {
  
  return $EstadoRutaCopyWith<$Res>(_self.ruta, (value) {
    return _then(_self.copyWith(ruta: value));
  });
}
}

// dart format on
