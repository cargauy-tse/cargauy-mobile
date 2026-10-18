// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'empresa.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Empresa {

 String get id; String get nombre; String get numero; Rubro get rubro;
/// Create a copy of Empresa
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmpresaCopyWith<Empresa> get copyWith => _$EmpresaCopyWithImpl<Empresa>(this as Empresa, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Empresa;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Empresa&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nombre, _this.nombre) || other.nombre == _this.nombre)&&(identical(other.numero, _this.numero) || other.numero == _this.numero)&&(identical(other.rubro, _this.rubro) || other.rubro == _this.rubro));
}


@override
int get hashCode {
  final _this = this as Empresa;
  return Object.hash(runtimeType,_this.id,_this.nombre,_this.numero,_this.rubro);
}

@override
String toString() {
  final _this = this as Empresa;
  return 'Empresa(id: ${_this.id}, nombre: ${_this.nombre}, numero: ${_this.numero}, rubro: ${_this.rubro})';
}


}

/// @nodoc
abstract mixin class $EmpresaCopyWith<$Res>  {
  factory $EmpresaCopyWith(Empresa value, $Res Function(Empresa) _then) = _$EmpresaCopyWithImpl;
@useResult
$Res call({
 String id, String nombre, String numero, Rubro rubro
});




}
/// @nodoc
class _$EmpresaCopyWithImpl<$Res>
    implements $EmpresaCopyWith<$Res> {
  _$EmpresaCopyWithImpl(this._self, this._then);

  final Empresa _self;
  final $Res Function(Empresa) _then;

/// Create a copy of Empresa
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nombre = null,Object? numero = null,Object? rubro = null,}) {
  return _then(Empresa(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,numero: null == numero ? _self.numero : numero // ignore: cast_nullable_to_non_nullable
as String,rubro: null == rubro ? _self.rubro : rubro // ignore: cast_nullable_to_non_nullable
as Rubro,
  ));
}

}


/// Adds pattern-matching-related methods to [Empresa].
extension EmpresaPatterns on Empresa {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Empresa value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Empresa() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Empresa value)  $default,){
final _that = this;
switch (_that) {
case _Empresa():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Empresa value)?  $default,){
final _that = this;
switch (_that) {
case _Empresa() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nombre,  String numero,  Rubro rubro)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Empresa() when $default != null:
return $default(_that.id,_that.nombre,_that.numero,_that.rubro);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nombre,  String numero,  Rubro rubro)  $default,) {final _that = this;
switch (_that) {
case _Empresa():
return $default(_that.id,_that.nombre,_that.numero,_that.rubro);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nombre,  String numero,  Rubro rubro)?  $default,) {final _that = this;
switch (_that) {
case _Empresa() when $default != null:
return $default(_that.id,_that.nombre,_that.numero,_that.rubro);case _:
  return null;

}
}

}

/// @nodoc


class _Empresa implements Empresa {
  const _Empresa({required this.id, required this.nombre, required this.numero, required this.rubro});
  

@override final  String id;
@override final  String nombre;
@override final  String numero;
@override final  Rubro rubro;

/// Create a copy of Empresa
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmpresaCopyWith<_Empresa> get copyWith => __$EmpresaCopyWithImpl<_Empresa>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Empresa&&(identical(other.id, id) || other.id == id)&&(identical(other.nombre, nombre) || other.nombre == nombre)&&(identical(other.numero, numero) || other.numero == numero)&&(identical(other.rubro, rubro) || other.rubro == rubro));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,nombre,numero,rubro);
}

@override
String toString() {
    return 'Empresa(id: $id, nombre: $nombre, numero: $numero, rubro: $rubro)';
}


}

/// @nodoc
abstract mixin class _$EmpresaCopyWith<$Res> implements $EmpresaCopyWith<$Res> {
  factory _$EmpresaCopyWith(_Empresa value, $Res Function(_Empresa) _then) = __$EmpresaCopyWithImpl;
@override @useResult
$Res call({
 String id, String nombre, String numero, Rubro rubro
});




}
/// @nodoc
class __$EmpresaCopyWithImpl<$Res>
    implements _$EmpresaCopyWith<$Res> {
  __$EmpresaCopyWithImpl(this._self, this._then);

  final _Empresa _self;
  final $Res Function(_Empresa) _then;

/// Create a copy of Empresa
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nombre = null,Object? numero = null,Object? rubro = null,}) {
  return _then(_Empresa(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,numero: null == numero ? _self.numero : numero // ignore: cast_nullable_to_non_nullable
as String,rubro: null == rubro ? _self.rubro : rubro // ignore: cast_nullable_to_non_nullable
as Rubro,
  ));
}


}

// dart format on
