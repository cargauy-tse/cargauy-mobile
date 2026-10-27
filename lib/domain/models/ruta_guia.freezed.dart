// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ruta_guia.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RutaGuia {

/// De cerca del origen a cerca del destino (a lo sumo ~1 km, porque el
/// trazado se ajusta a la calle).
 List<Coordenada> get puntos; double get distanciaKm;/// Estimada al crear o modificar la guía.
 Duration get duracion;
/// Create a copy of RutaGuia
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RutaGuiaCopyWith<RutaGuia> get copyWith => _$RutaGuiaCopyWithImpl<RutaGuia>(this as RutaGuia, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RutaGuia;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RutaGuia&&const DeepCollectionEquality().equals(other.puntos, _this.puntos)&&(identical(other.distanciaKm, _this.distanciaKm) || other.distanciaKm == _this.distanciaKm)&&(identical(other.duracion, _this.duracion) || other.duracion == _this.duracion));
}


@override
int get hashCode {
  final _this = this as RutaGuia;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.puntos),_this.distanciaKm,_this.duracion);
}

@override
String toString() {
  final _this = this as RutaGuia;
  return 'RutaGuia(puntos: ${_this.puntos}, distanciaKm: ${_this.distanciaKm}, duracion: ${_this.duracion})';
}


}

/// @nodoc
abstract mixin class $RutaGuiaCopyWith<$Res>  {
  factory $RutaGuiaCopyWith(RutaGuia value, $Res Function(RutaGuia) _then) = _$RutaGuiaCopyWithImpl;
@useResult
$Res call({
 List<Coordenada> puntos, double distanciaKm, Duration duracion
});




}
/// @nodoc
class _$RutaGuiaCopyWithImpl<$Res>
    implements $RutaGuiaCopyWith<$Res> {
  _$RutaGuiaCopyWithImpl(this._self, this._then);

  final RutaGuia _self;
  final $Res Function(RutaGuia) _then;

/// Create a copy of RutaGuia
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? puntos = null,Object? distanciaKm = null,Object? duracion = null,}) {
  return _then(RutaGuia(
puntos: null == puntos ? _self.puntos : puntos // ignore: cast_nullable_to_non_nullable
as List<Coordenada>,distanciaKm: null == distanciaKm ? _self.distanciaKm : distanciaKm // ignore: cast_nullable_to_non_nullable
as double,duracion: null == duracion ? _self.duracion : duracion // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}

}


/// Adds pattern-matching-related methods to [RutaGuia].
extension RutaGuiaPatterns on RutaGuia {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RutaGuia value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RutaGuia() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RutaGuia value)  $default,){
final _that = this;
switch (_that) {
case _RutaGuia():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RutaGuia value)?  $default,){
final _that = this;
switch (_that) {
case _RutaGuia() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Coordenada> puntos,  double distanciaKm,  Duration duracion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RutaGuia() when $default != null:
return $default(_that.puntos,_that.distanciaKm,_that.duracion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Coordenada> puntos,  double distanciaKm,  Duration duracion)  $default,) {final _that = this;
switch (_that) {
case _RutaGuia():
return $default(_that.puntos,_that.distanciaKm,_that.duracion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Coordenada> puntos,  double distanciaKm,  Duration duracion)?  $default,) {final _that = this;
switch (_that) {
case _RutaGuia() when $default != null:
return $default(_that.puntos,_that.distanciaKm,_that.duracion);case _:
  return null;

}
}

}

/// @nodoc


class _RutaGuia implements RutaGuia {
  const _RutaGuia({required  List<Coordenada> puntos, required this.distanciaKm, required this.duracion}): _puntos = puntos;
  

/// De cerca del origen a cerca del destino (a lo sumo ~1 km, porque el
/// trazado se ajusta a la calle).
 final  List<Coordenada> _puntos;
/// De cerca del origen a cerca del destino (a lo sumo ~1 km, porque el
/// trazado se ajusta a la calle).
@override List<Coordenada> get puntos {
  if (_puntos is EqualUnmodifiableListView) return _puntos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_puntos);
}

@override final  double distanciaKm;
/// Estimada al crear o modificar la guía.
@override final  Duration duracion;

/// Create a copy of RutaGuia
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RutaGuiaCopyWith<_RutaGuia> get copyWith => __$RutaGuiaCopyWithImpl<_RutaGuia>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RutaGuia&&const DeepCollectionEquality().equals(other.puntos, _puntos)&&(identical(other.distanciaKm, distanciaKm) || other.distanciaKm == distanciaKm)&&(identical(other.duracion, duracion) || other.duracion == duracion));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_puntos),distanciaKm,duracion);
}

@override
String toString() {
    return 'RutaGuia(puntos: $puntos, distanciaKm: $distanciaKm, duracion: $duracion)';
}


}

/// @nodoc
abstract mixin class _$RutaGuiaCopyWith<$Res> implements $RutaGuiaCopyWith<$Res> {
  factory _$RutaGuiaCopyWith(_RutaGuia value, $Res Function(_RutaGuia) _then) = __$RutaGuiaCopyWithImpl;
@override @useResult
$Res call({
 List<Coordenada> puntos, double distanciaKm, Duration duracion
});




}
/// @nodoc
class __$RutaGuiaCopyWithImpl<$Res>
    implements _$RutaGuiaCopyWith<$Res> {
  __$RutaGuiaCopyWithImpl(this._self, this._then);

  final _RutaGuia _self;
  final $Res Function(_RutaGuia) _then;

/// Create a copy of RutaGuia
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? puntos = null,Object? distanciaKm = null,Object? duracion = null,}) {
  return _then(_RutaGuia(
puntos: null == puntos ? _self._puntos : puntos // ignore: cast_nullable_to_non_nullable
as List<Coordenada>,distanciaKm: null == distanciaKm ? _self.distanciaKm : distanciaKm // ignore: cast_nullable_to_non_nullable
as double,duracion: null == duracion ? _self.duracion : duracion // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}


}

/// @nodoc
mixin _$EstadoRuta {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EstadoRuta);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'EstadoRuta()';
}


}

/// @nodoc
class $EstadoRutaCopyWith<$Res>  {
$EstadoRutaCopyWith(EstadoRuta _, $Res Function(EstadoRuta) __);
}


/// Adds pattern-matching-related methods to [EstadoRuta].
extension EstadoRutaPatterns on EstadoRuta {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( RutaNoCacheada value)?  noCacheada,TResult Function( SinRuta value)?  sinRuta,TResult Function( RutaDisponible value)?  disponible,required TResult orElse(),}){
final _that = this;
switch (_that) {
case RutaNoCacheada() when noCacheada != null:
return noCacheada(_that);case SinRuta() when sinRuta != null:
return sinRuta(_that);case RutaDisponible() when disponible != null:
return disponible(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( RutaNoCacheada value)  noCacheada,required TResult Function( SinRuta value)  sinRuta,required TResult Function( RutaDisponible value)  disponible,}){
final _that = this;
switch (_that) {
case RutaNoCacheada():
return noCacheada(_that);case SinRuta():
return sinRuta(_that);case RutaDisponible():
return disponible(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( RutaNoCacheada value)?  noCacheada,TResult? Function( SinRuta value)?  sinRuta,TResult? Function( RutaDisponible value)?  disponible,}){
final _that = this;
switch (_that) {
case RutaNoCacheada() when noCacheada != null:
return noCacheada(_that);case SinRuta() when sinRuta != null:
return sinRuta(_that);case RutaDisponible() when disponible != null:
return disponible(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  noCacheada,TResult Function()?  sinRuta,TResult Function( RutaGuia ruta)?  disponible,required TResult orElse(),}) {final _that = this;
switch (_that) {
case RutaNoCacheada() when noCacheada != null:
return noCacheada();case SinRuta() when sinRuta != null:
return sinRuta();case RutaDisponible() when disponible != null:
return disponible(_that.ruta);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  noCacheada,required TResult Function()  sinRuta,required TResult Function( RutaGuia ruta)  disponible,}) {final _that = this;
switch (_that) {
case RutaNoCacheada():
return noCacheada();case SinRuta():
return sinRuta();case RutaDisponible():
return disponible(_that.ruta);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  noCacheada,TResult? Function()?  sinRuta,TResult? Function( RutaGuia ruta)?  disponible,}) {final _that = this;
switch (_that) {
case RutaNoCacheada() when noCacheada != null:
return noCacheada();case SinRuta() when sinRuta != null:
return sinRuta();case RutaDisponible() when disponible != null:
return disponible(_that.ruta);case _:
  return null;

}
}

}

/// @nodoc


class RutaNoCacheada implements EstadoRuta {
  const RutaNoCacheada();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RutaNoCacheada);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'EstadoRuta.noCacheada()';
}


}




/// @nodoc


class SinRuta implements EstadoRuta {
  const SinRuta();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SinRuta);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'EstadoRuta.sinRuta()';
}


}




/// @nodoc


class RutaDisponible implements EstadoRuta {
  const RutaDisponible(this.ruta);
  

 final  RutaGuia ruta;

/// Create a copy of EstadoRuta
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RutaDisponibleCopyWith<RutaDisponible> get copyWith => _$RutaDisponibleCopyWithImpl<RutaDisponible>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RutaDisponible&&(identical(other.ruta, ruta) || other.ruta == ruta));
}


@override
int get hashCode {
    return Object.hash(runtimeType,ruta);
}

@override
String toString() {
    return 'EstadoRuta.disponible(ruta: $ruta)';
}


}

/// @nodoc
abstract mixin class $RutaDisponibleCopyWith<$Res> implements $EstadoRutaCopyWith<$Res> {
  factory $RutaDisponibleCopyWith(RutaDisponible value, $Res Function(RutaDisponible) _then) = _$RutaDisponibleCopyWithImpl;
@useResult
$Res call({
 RutaGuia ruta
});


$RutaGuiaCopyWith<$Res> get ruta;

}
/// @nodoc
class _$RutaDisponibleCopyWithImpl<$Res>
    implements $RutaDisponibleCopyWith<$Res> {
  _$RutaDisponibleCopyWithImpl(this._self, this._then);

  final RutaDisponible _self;
  final $Res Function(RutaDisponible) _then;

/// Create a copy of EstadoRuta
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? ruta = null,}) {
  return _then(RutaDisponible(
null == ruta ? _self.ruta : ruta // ignore: cast_nullable_to_non_nullable
as RutaGuia,
  ));
}

/// Create a copy of EstadoRuta
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RutaGuiaCopyWith<$Res> get ruta {
  
  return $RutaGuiaCopyWith<$Res>(_self.ruta, (value) {
    return _then(_self.copyWith(ruta: value));
  });
}
}

// dart format on
