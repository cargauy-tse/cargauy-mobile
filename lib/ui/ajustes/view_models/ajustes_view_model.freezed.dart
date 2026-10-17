// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ajustes_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AjustesState {

 String get nombreCompleto; String get iniciales; String get ci; String get rol;
/// Create a copy of AjustesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AjustesStateCopyWith<AjustesState> get copyWith => _$AjustesStateCopyWithImpl<AjustesState>(this as AjustesState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AjustesState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AjustesState&&(identical(other.nombreCompleto, _this.nombreCompleto) || other.nombreCompleto == _this.nombreCompleto)&&(identical(other.iniciales, _this.iniciales) || other.iniciales == _this.iniciales)&&(identical(other.ci, _this.ci) || other.ci == _this.ci)&&(identical(other.rol, _this.rol) || other.rol == _this.rol));
}


@override
int get hashCode {
  final _this = this as AjustesState;
  return Object.hash(runtimeType,_this.nombreCompleto,_this.iniciales,_this.ci,_this.rol);
}

@override
String toString() {
  final _this = this as AjustesState;
  return 'AjustesState(nombreCompleto: ${_this.nombreCompleto}, iniciales: ${_this.iniciales}, ci: ${_this.ci}, rol: ${_this.rol})';
}


}

/// @nodoc
abstract mixin class $AjustesStateCopyWith<$Res>  {
  factory $AjustesStateCopyWith(AjustesState value, $Res Function(AjustesState) _then) = _$AjustesStateCopyWithImpl;
@useResult
$Res call({
 String nombreCompleto, String iniciales, String ci, String rol
});




}
/// @nodoc
class _$AjustesStateCopyWithImpl<$Res>
    implements $AjustesStateCopyWith<$Res> {
  _$AjustesStateCopyWithImpl(this._self, this._then);

  final AjustesState _self;
  final $Res Function(AjustesState) _then;

/// Create a copy of AjustesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nombreCompleto = null,Object? iniciales = null,Object? ci = null,Object? rol = null,}) {
  return _then(AjustesState(
nombreCompleto: null == nombreCompleto ? _self.nombreCompleto : nombreCompleto // ignore: cast_nullable_to_non_nullable
as String,iniciales: null == iniciales ? _self.iniciales : iniciales // ignore: cast_nullable_to_non_nullable
as String,ci: null == ci ? _self.ci : ci // ignore: cast_nullable_to_non_nullable
as String,rol: null == rol ? _self.rol : rol // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AjustesState].
extension AjustesStatePatterns on AjustesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AjustesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AjustesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AjustesState value)  $default,){
final _that = this;
switch (_that) {
case _AjustesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AjustesState value)?  $default,){
final _that = this;
switch (_that) {
case _AjustesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nombreCompleto,  String iniciales,  String ci,  String rol)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AjustesState() when $default != null:
return $default(_that.nombreCompleto,_that.iniciales,_that.ci,_that.rol);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nombreCompleto,  String iniciales,  String ci,  String rol)  $default,) {final _that = this;
switch (_that) {
case _AjustesState():
return $default(_that.nombreCompleto,_that.iniciales,_that.ci,_that.rol);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nombreCompleto,  String iniciales,  String ci,  String rol)?  $default,) {final _that = this;
switch (_that) {
case _AjustesState() when $default != null:
return $default(_that.nombreCompleto,_that.iniciales,_that.ci,_that.rol);case _:
  return null;

}
}

}

/// @nodoc


class _AjustesState implements AjustesState {
  const _AjustesState({required this.nombreCompleto, required this.iniciales, required this.ci, required this.rol});
  

@override final  String nombreCompleto;
@override final  String iniciales;
@override final  String ci;
@override final  String rol;

/// Create a copy of AjustesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AjustesStateCopyWith<_AjustesState> get copyWith => __$AjustesStateCopyWithImpl<_AjustesState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AjustesState&&(identical(other.nombreCompleto, nombreCompleto) || other.nombreCompleto == nombreCompleto)&&(identical(other.iniciales, iniciales) || other.iniciales == iniciales)&&(identical(other.ci, ci) || other.ci == ci)&&(identical(other.rol, rol) || other.rol == rol));
}


@override
int get hashCode {
    return Object.hash(runtimeType,nombreCompleto,iniciales,ci,rol);
}

@override
String toString() {
    return 'AjustesState(nombreCompleto: $nombreCompleto, iniciales: $iniciales, ci: $ci, rol: $rol)';
}


}

/// @nodoc
abstract mixin class _$AjustesStateCopyWith<$Res> implements $AjustesStateCopyWith<$Res> {
  factory _$AjustesStateCopyWith(_AjustesState value, $Res Function(_AjustesState) _then) = __$AjustesStateCopyWithImpl;
@override @useResult
$Res call({
 String nombreCompleto, String iniciales, String ci, String rol
});




}
/// @nodoc
class __$AjustesStateCopyWithImpl<$Res>
    implements _$AjustesStateCopyWith<$Res> {
  __$AjustesStateCopyWithImpl(this._self, this._then);

  final _AjustesState _self;
  final $Res Function(_AjustesState) _then;

/// Create a copy of AjustesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nombreCompleto = null,Object? iniciales = null,Object? ci = null,Object? rol = null,}) {
  return _then(_AjustesState(
nombreCompleto: null == nombreCompleto ? _self.nombreCompleto : nombreCompleto // ignore: cast_nullable_to_non_nullable
as String,iniciales: null == iniciales ? _self.iniciales : iniciales // ignore: cast_nullable_to_non_nullable
as String,ci: null == ci ? _self.ci : ci // ignore: cast_nullable_to_non_nullable
as String,rol: null == rol ? _self.rol : rol // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
