// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'registrar_evento_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RegistrarEventoState {

 TipoEvento get tipo;/// Rutas temporales de las fotos elegidas; solo se usan en incidentes.
 List<String> get fotos; bool get guardando;
/// Create a copy of RegistrarEventoState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegistrarEventoStateCopyWith<RegistrarEventoState> get copyWith => _$RegistrarEventoStateCopyWithImpl<RegistrarEventoState>(this as RegistrarEventoState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RegistrarEventoState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegistrarEventoState&&(identical(other.tipo, _this.tipo) || other.tipo == _this.tipo)&&const DeepCollectionEquality().equals(other.fotos, _this.fotos)&&(identical(other.guardando, _this.guardando) || other.guardando == _this.guardando));
}


@override
int get hashCode {
  final _this = this as RegistrarEventoState;
  return Object.hash(runtimeType,_this.tipo,const DeepCollectionEquality().hash(_this.fotos),_this.guardando);
}

@override
String toString() {
  final _this = this as RegistrarEventoState;
  return 'RegistrarEventoState(tipo: ${_this.tipo}, fotos: ${_this.fotos}, guardando: ${_this.guardando})';
}


}

/// @nodoc
abstract mixin class $RegistrarEventoStateCopyWith<$Res>  {
  factory $RegistrarEventoStateCopyWith(RegistrarEventoState value, $Res Function(RegistrarEventoState) _then) = _$RegistrarEventoStateCopyWithImpl;
@useResult
$Res call({
 TipoEvento tipo, List<String> fotos, bool guardando
});




}
/// @nodoc
class _$RegistrarEventoStateCopyWithImpl<$Res>
    implements $RegistrarEventoStateCopyWith<$Res> {
  _$RegistrarEventoStateCopyWithImpl(this._self, this._then);

  final RegistrarEventoState _self;
  final $Res Function(RegistrarEventoState) _then;

/// Create a copy of RegistrarEventoState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tipo = null,Object? fotos = null,Object? guardando = null,}) {
  return _then(RegistrarEventoState(
tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as TipoEvento,fotos: null == fotos ? _self.fotos : fotos // ignore: cast_nullable_to_non_nullable
as List<String>,guardando: null == guardando ? _self.guardando : guardando // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [RegistrarEventoState].
extension RegistrarEventoStatePatterns on RegistrarEventoState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RegistrarEventoState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RegistrarEventoState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RegistrarEventoState value)  $default,){
final _that = this;
switch (_that) {
case _RegistrarEventoState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RegistrarEventoState value)?  $default,){
final _that = this;
switch (_that) {
case _RegistrarEventoState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TipoEvento tipo,  List<String> fotos,  bool guardando)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RegistrarEventoState() when $default != null:
return $default(_that.tipo,_that.fotos,_that.guardando);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TipoEvento tipo,  List<String> fotos,  bool guardando)  $default,) {final _that = this;
switch (_that) {
case _RegistrarEventoState():
return $default(_that.tipo,_that.fotos,_that.guardando);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TipoEvento tipo,  List<String> fotos,  bool guardando)?  $default,) {final _that = this;
switch (_that) {
case _RegistrarEventoState() when $default != null:
return $default(_that.tipo,_that.fotos,_that.guardando);case _:
  return null;

}
}

}

/// @nodoc


class _RegistrarEventoState extends RegistrarEventoState {
  const _RegistrarEventoState({this.tipo = TipoEvento.carga,  List<String> fotos = const [], this.guardando = false}): _fotos = fotos,super._();
  

@override@JsonKey() final  TipoEvento tipo;
/// Rutas temporales de las fotos elegidas; solo se usan en incidentes.
 final  List<String> _fotos;
/// Rutas temporales de las fotos elegidas; solo se usan en incidentes.
@override@JsonKey() List<String> get fotos {
  if (_fotos is EqualUnmodifiableListView) return _fotos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fotos);
}

@override@JsonKey() final  bool guardando;

/// Create a copy of RegistrarEventoState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegistrarEventoStateCopyWith<_RegistrarEventoState> get copyWith => __$RegistrarEventoStateCopyWithImpl<_RegistrarEventoState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegistrarEventoState&&(identical(other.tipo, tipo) || other.tipo == tipo)&&const DeepCollectionEquality().equals(other.fotos, _fotos)&&(identical(other.guardando, guardando) || other.guardando == guardando));
}


@override
int get hashCode {
    return Object.hash(runtimeType,tipo,const DeepCollectionEquality().hash(_fotos),guardando);
}

@override
String toString() {
    return 'RegistrarEventoState(tipo: $tipo, fotos: $fotos, guardando: $guardando)';
}


}

/// @nodoc
abstract mixin class _$RegistrarEventoStateCopyWith<$Res> implements $RegistrarEventoStateCopyWith<$Res> {
  factory _$RegistrarEventoStateCopyWith(_RegistrarEventoState value, $Res Function(_RegistrarEventoState) _then) = __$RegistrarEventoStateCopyWithImpl;
@override @useResult
$Res call({
 TipoEvento tipo, List<String> fotos, bool guardando
});




}
/// @nodoc
class __$RegistrarEventoStateCopyWithImpl<$Res>
    implements _$RegistrarEventoStateCopyWith<$Res> {
  __$RegistrarEventoStateCopyWithImpl(this._self, this._then);

  final _RegistrarEventoState _self;
  final $Res Function(_RegistrarEventoState) _then;

/// Create a copy of RegistrarEventoState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tipo = null,Object? fotos = null,Object? guardando = null,}) {
  return _then(_RegistrarEventoState(
tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as TipoEvento,fotos: null == fotos ? _self._fotos : fotos // ignore: cast_nullable_to_non_nullable
as List<String>,guardando: null == guardando ? _self.guardando : guardando // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
