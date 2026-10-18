// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vehiculo.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Vehiculo {

 String get id; String get matricula; String get marca; String get modelo;/// En kg.
 double get peso;/// Carga máxima, en kg.
 double get capacidad; String get empresaId;
/// Create a copy of Vehiculo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VehiculoCopyWith<Vehiculo> get copyWith => _$VehiculoCopyWithImpl<Vehiculo>(this as Vehiculo, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Vehiculo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Vehiculo&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.matricula, _this.matricula) || other.matricula == _this.matricula)&&(identical(other.marca, _this.marca) || other.marca == _this.marca)&&(identical(other.modelo, _this.modelo) || other.modelo == _this.modelo)&&(identical(other.peso, _this.peso) || other.peso == _this.peso)&&(identical(other.capacidad, _this.capacidad) || other.capacidad == _this.capacidad)&&(identical(other.empresaId, _this.empresaId) || other.empresaId == _this.empresaId));
}


@override
int get hashCode {
  final _this = this as Vehiculo;
  return Object.hash(runtimeType,_this.id,_this.matricula,_this.marca,_this.modelo,_this.peso,_this.capacidad,_this.empresaId);
}

@override
String toString() {
  final _this = this as Vehiculo;
  return 'Vehiculo(id: ${_this.id}, matricula: ${_this.matricula}, marca: ${_this.marca}, modelo: ${_this.modelo}, peso: ${_this.peso}, capacidad: ${_this.capacidad}, empresaId: ${_this.empresaId})';
}


}

/// @nodoc
abstract mixin class $VehiculoCopyWith<$Res>  {
  factory $VehiculoCopyWith(Vehiculo value, $Res Function(Vehiculo) _then) = _$VehiculoCopyWithImpl;
@useResult
$Res call({
 String id, String matricula, String marca, String modelo, double peso, double capacidad, String empresaId
});




}
/// @nodoc
class _$VehiculoCopyWithImpl<$Res>
    implements $VehiculoCopyWith<$Res> {
  _$VehiculoCopyWithImpl(this._self, this._then);

  final Vehiculo _self;
  final $Res Function(Vehiculo) _then;

/// Create a copy of Vehiculo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? matricula = null,Object? marca = null,Object? modelo = null,Object? peso = null,Object? capacidad = null,Object? empresaId = null,}) {
  return _then(Vehiculo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,matricula: null == matricula ? _self.matricula : matricula // ignore: cast_nullable_to_non_nullable
as String,marca: null == marca ? _self.marca : marca // ignore: cast_nullable_to_non_nullable
as String,modelo: null == modelo ? _self.modelo : modelo // ignore: cast_nullable_to_non_nullable
as String,peso: null == peso ? _self.peso : peso // ignore: cast_nullable_to_non_nullable
as double,capacidad: null == capacidad ? _self.capacidad : capacidad // ignore: cast_nullable_to_non_nullable
as double,empresaId: null == empresaId ? _self.empresaId : empresaId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Vehiculo].
extension VehiculoPatterns on Vehiculo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Vehiculo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Vehiculo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Vehiculo value)  $default,){
final _that = this;
switch (_that) {
case _Vehiculo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Vehiculo value)?  $default,){
final _that = this;
switch (_that) {
case _Vehiculo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String matricula,  String marca,  String modelo,  double peso,  double capacidad,  String empresaId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Vehiculo() when $default != null:
return $default(_that.id,_that.matricula,_that.marca,_that.modelo,_that.peso,_that.capacidad,_that.empresaId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String matricula,  String marca,  String modelo,  double peso,  double capacidad,  String empresaId)  $default,) {final _that = this;
switch (_that) {
case _Vehiculo():
return $default(_that.id,_that.matricula,_that.marca,_that.modelo,_that.peso,_that.capacidad,_that.empresaId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String matricula,  String marca,  String modelo,  double peso,  double capacidad,  String empresaId)?  $default,) {final _that = this;
switch (_that) {
case _Vehiculo() when $default != null:
return $default(_that.id,_that.matricula,_that.marca,_that.modelo,_that.peso,_that.capacidad,_that.empresaId);case _:
  return null;

}
}

}

/// @nodoc


class _Vehiculo implements Vehiculo {
  const _Vehiculo({required this.id, required this.matricula, required this.marca, required this.modelo, required this.peso, required this.capacidad, required this.empresaId});
  

@override final  String id;
@override final  String matricula;
@override final  String marca;
@override final  String modelo;
/// En kg.
@override final  double peso;
/// Carga máxima, en kg.
@override final  double capacidad;
@override final  String empresaId;

/// Create a copy of Vehiculo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VehiculoCopyWith<_Vehiculo> get copyWith => __$VehiculoCopyWithImpl<_Vehiculo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Vehiculo&&(identical(other.id, id) || other.id == id)&&(identical(other.matricula, matricula) || other.matricula == matricula)&&(identical(other.marca, marca) || other.marca == marca)&&(identical(other.modelo, modelo) || other.modelo == modelo)&&(identical(other.peso, peso) || other.peso == peso)&&(identical(other.capacidad, capacidad) || other.capacidad == capacidad)&&(identical(other.empresaId, empresaId) || other.empresaId == empresaId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,matricula,marca,modelo,peso,capacidad,empresaId);
}

@override
String toString() {
    return 'Vehiculo(id: $id, matricula: $matricula, marca: $marca, modelo: $modelo, peso: $peso, capacidad: $capacidad, empresaId: $empresaId)';
}


}

/// @nodoc
abstract mixin class _$VehiculoCopyWith<$Res> implements $VehiculoCopyWith<$Res> {
  factory _$VehiculoCopyWith(_Vehiculo value, $Res Function(_Vehiculo) _then) = __$VehiculoCopyWithImpl;
@override @useResult
$Res call({
 String id, String matricula, String marca, String modelo, double peso, double capacidad, String empresaId
});




}
/// @nodoc
class __$VehiculoCopyWithImpl<$Res>
    implements _$VehiculoCopyWith<$Res> {
  __$VehiculoCopyWithImpl(this._self, this._then);

  final _Vehiculo _self;
  final $Res Function(_Vehiculo) _then;

/// Create a copy of Vehiculo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? matricula = null,Object? marca = null,Object? modelo = null,Object? peso = null,Object? capacidad = null,Object? empresaId = null,}) {
  return _then(_Vehiculo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,matricula: null == matricula ? _self.matricula : matricula // ignore: cast_nullable_to_non_nullable
as String,marca: null == marca ? _self.marca : marca // ignore: cast_nullable_to_non_nullable
as String,modelo: null == modelo ? _self.modelo : modelo // ignore: cast_nullable_to_non_nullable
as String,peso: null == peso ? _self.peso : peso // ignore: cast_nullable_to_non_nullable
as double,capacidad: null == capacidad ? _self.capacidad : capacidad // ignore: cast_nullable_to_non_nullable
as double,empresaId: null == empresaId ? _self.empresaId : empresaId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
