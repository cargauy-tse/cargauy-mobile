// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sesion.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Sesion {

 DateTime get expiraEn; String get rol; String get ci; String get nombre; String get apellido;
/// Create a copy of Sesion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SesionCopyWith<Sesion> get copyWith => _$SesionCopyWithImpl<Sesion>(this as Sesion, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Sesion;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Sesion&&(identical(other.expiraEn, _this.expiraEn) || other.expiraEn == _this.expiraEn)&&(identical(other.rol, _this.rol) || other.rol == _this.rol)&&(identical(other.ci, _this.ci) || other.ci == _this.ci)&&(identical(other.nombre, _this.nombre) || other.nombre == _this.nombre)&&(identical(other.apellido, _this.apellido) || other.apellido == _this.apellido));
}


@override
int get hashCode {
  final _this = this as Sesion;
  return Object.hash(runtimeType,_this.expiraEn,_this.rol,_this.ci,_this.nombre,_this.apellido);
}

@override
String toString() {
  final _this = this as Sesion;
  return 'Sesion(expiraEn: ${_this.expiraEn}, rol: ${_this.rol}, ci: ${_this.ci}, nombre: ${_this.nombre}, apellido: ${_this.apellido})';
}


}

/// @nodoc
abstract mixin class $SesionCopyWith<$Res>  {
  factory $SesionCopyWith(Sesion value, $Res Function(Sesion) _then) = _$SesionCopyWithImpl;
@useResult
$Res call({
 DateTime expiraEn, String rol, String ci, String nombre, String apellido
});




}
/// @nodoc
class _$SesionCopyWithImpl<$Res>
    implements $SesionCopyWith<$Res> {
  _$SesionCopyWithImpl(this._self, this._then);

  final Sesion _self;
  final $Res Function(Sesion) _then;

/// Create a copy of Sesion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? expiraEn = null,Object? rol = null,Object? ci = null,Object? nombre = null,Object? apellido = null,}) {
  return _then(Sesion(
expiraEn: null == expiraEn ? _self.expiraEn : expiraEn // ignore: cast_nullable_to_non_nullable
as DateTime,rol: null == rol ? _self.rol : rol // ignore: cast_nullable_to_non_nullable
as String,ci: null == ci ? _self.ci : ci // ignore: cast_nullable_to_non_nullable
as String,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,apellido: null == apellido ? _self.apellido : apellido // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Sesion].
extension SesionPatterns on Sesion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Sesion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Sesion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Sesion value)  $default,){
final _that = this;
switch (_that) {
case _Sesion():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Sesion value)?  $default,){
final _that = this;
switch (_that) {
case _Sesion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime expiraEn,  String rol,  String ci,  String nombre,  String apellido)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Sesion() when $default != null:
return $default(_that.expiraEn,_that.rol,_that.ci,_that.nombre,_that.apellido);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime expiraEn,  String rol,  String ci,  String nombre,  String apellido)  $default,) {final _that = this;
switch (_that) {
case _Sesion():
return $default(_that.expiraEn,_that.rol,_that.ci,_that.nombre,_that.apellido);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime expiraEn,  String rol,  String ci,  String nombre,  String apellido)?  $default,) {final _that = this;
switch (_that) {
case _Sesion() when $default != null:
return $default(_that.expiraEn,_that.rol,_that.ci,_that.nombre,_that.apellido);case _:
  return null;

}
}

}

/// @nodoc


class _Sesion implements Sesion {
  const _Sesion({required this.expiraEn, required this.rol, required this.ci, required this.nombre, required this.apellido});
  

@override final  DateTime expiraEn;
@override final  String rol;
@override final  String ci;
@override final  String nombre;
@override final  String apellido;

/// Create a copy of Sesion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SesionCopyWith<_Sesion> get copyWith => __$SesionCopyWithImpl<_Sesion>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Sesion&&(identical(other.expiraEn, expiraEn) || other.expiraEn == expiraEn)&&(identical(other.rol, rol) || other.rol == rol)&&(identical(other.ci, ci) || other.ci == ci)&&(identical(other.nombre, nombre) || other.nombre == nombre)&&(identical(other.apellido, apellido) || other.apellido == apellido));
}


@override
int get hashCode {
    return Object.hash(runtimeType,expiraEn,rol,ci,nombre,apellido);
}

@override
String toString() {
    return 'Sesion(expiraEn: $expiraEn, rol: $rol, ci: $ci, nombre: $nombre, apellido: $apellido)';
}


}

/// @nodoc
abstract mixin class _$SesionCopyWith<$Res> implements $SesionCopyWith<$Res> {
  factory _$SesionCopyWith(_Sesion value, $Res Function(_Sesion) _then) = __$SesionCopyWithImpl;
@override @useResult
$Res call({
 DateTime expiraEn, String rol, String ci, String nombre, String apellido
});




}
/// @nodoc
class __$SesionCopyWithImpl<$Res>
    implements _$SesionCopyWith<$Res> {
  __$SesionCopyWithImpl(this._self, this._then);

  final _Sesion _self;
  final $Res Function(_Sesion) _then;

/// Create a copy of Sesion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? expiraEn = null,Object? rol = null,Object? ci = null,Object? nombre = null,Object? apellido = null,}) {
  return _then(_Sesion(
expiraEn: null == expiraEn ? _self.expiraEn : expiraEn // ignore: cast_nullable_to_non_nullable
as DateTime,rol: null == rol ? _self.rol : rol // ignore: cast_nullable_to_non_nullable
as String,ci: null == ci ? _self.ci : ci // ignore: cast_nullable_to_non_nullable
as String,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,apellido: null == apellido ? _self.apellido : apellido // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
