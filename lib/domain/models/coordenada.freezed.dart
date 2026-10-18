// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coordenada.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Coordenada {

 double get latitud; double get longitud;
/// Create a copy of Coordenada
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoordenadaCopyWith<Coordenada> get copyWith => _$CoordenadaCopyWithImpl<Coordenada>(this as Coordenada, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Coordenada;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Coordenada&&(identical(other.latitud, _this.latitud) || other.latitud == _this.latitud)&&(identical(other.longitud, _this.longitud) || other.longitud == _this.longitud));
}


@override
int get hashCode {
  final _this = this as Coordenada;
  return Object.hash(runtimeType,_this.latitud,_this.longitud);
}

@override
String toString() {
  final _this = this as Coordenada;
  return 'Coordenada(latitud: ${_this.latitud}, longitud: ${_this.longitud})';
}


}

/// @nodoc
abstract mixin class $CoordenadaCopyWith<$Res>  {
  factory $CoordenadaCopyWith(Coordenada value, $Res Function(Coordenada) _then) = _$CoordenadaCopyWithImpl;
@useResult
$Res call({
 double latitud, double longitud
});




}
/// @nodoc
class _$CoordenadaCopyWithImpl<$Res>
    implements $CoordenadaCopyWith<$Res> {
  _$CoordenadaCopyWithImpl(this._self, this._then);

  final Coordenada _self;
  final $Res Function(Coordenada) _then;

/// Create a copy of Coordenada
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? latitud = null,Object? longitud = null,}) {
  return _then(Coordenada(
latitud: null == latitud ? _self.latitud : latitud // ignore: cast_nullable_to_non_nullable
as double,longitud: null == longitud ? _self.longitud : longitud // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [Coordenada].
extension CoordenadaPatterns on Coordenada {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Coordenada value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Coordenada() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Coordenada value)  $default,){
final _that = this;
switch (_that) {
case _Coordenada():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Coordenada value)?  $default,){
final _that = this;
switch (_that) {
case _Coordenada() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double latitud,  double longitud)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Coordenada() when $default != null:
return $default(_that.latitud,_that.longitud);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double latitud,  double longitud)  $default,) {final _that = this;
switch (_that) {
case _Coordenada():
return $default(_that.latitud,_that.longitud);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double latitud,  double longitud)?  $default,) {final _that = this;
switch (_that) {
case _Coordenada() when $default != null:
return $default(_that.latitud,_that.longitud);case _:
  return null;

}
}

}

/// @nodoc


class _Coordenada implements Coordenada {
  const _Coordenada({required this.latitud, required this.longitud});
  

@override final  double latitud;
@override final  double longitud;

/// Create a copy of Coordenada
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoordenadaCopyWith<_Coordenada> get copyWith => __$CoordenadaCopyWithImpl<_Coordenada>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Coordenada&&(identical(other.latitud, latitud) || other.latitud == latitud)&&(identical(other.longitud, longitud) || other.longitud == longitud));
}


@override
int get hashCode {
    return Object.hash(runtimeType,latitud,longitud);
}

@override
String toString() {
    return 'Coordenada(latitud: $latitud, longitud: $longitud)';
}


}

/// @nodoc
abstract mixin class _$CoordenadaCopyWith<$Res> implements $CoordenadaCopyWith<$Res> {
  factory _$CoordenadaCopyWith(_Coordenada value, $Res Function(_Coordenada) _then) = __$CoordenadaCopyWithImpl;
@override @useResult
$Res call({
 double latitud, double longitud
});




}
/// @nodoc
class __$CoordenadaCopyWithImpl<$Res>
    implements _$CoordenadaCopyWith<$Res> {
  __$CoordenadaCopyWithImpl(this._self, this._then);

  final _Coordenada _self;
  final $Res Function(_Coordenada) _then;

/// Create a copy of Coordenada
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? latitud = null,Object? longitud = null,}) {
  return _then(_Coordenada(
latitud: null == latitud ? _self.latitud : latitud // ignore: cast_nullable_to_non_nullable
as double,longitud: null == longitud ? _self.longitud : longitud // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
