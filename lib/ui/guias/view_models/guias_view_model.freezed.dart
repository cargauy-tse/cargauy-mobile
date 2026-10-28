// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'guias_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GuiasState {

/// Si es la lista del historial (finalizadas y no realizadas) y no la de
/// las vigentes.
 bool get historicas;/// `null` hasta la primera lectura de la base local.
 List<Guia>? get guias; List<Empresa> get empresas;/// Filtro activo; `null` muestra las de todas las empresas.
 String? get empresaSeleccionada;/// Guías por id de empresa, sin aplicar el filtro.
 Map<String, int> get cantidadPorEmpresa; bool get refrescando;/// Error del último refresco; los datos locales se siguen mostrando.
 ErrorSincronizacion? get error;/// `null` si nunca se refrescó con éxito.
 DateTime? get ultimaSincronizacion;
/// Create a copy of GuiasState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GuiasStateCopyWith<GuiasState> get copyWith => _$GuiasStateCopyWithImpl<GuiasState>(this as GuiasState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GuiasState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GuiasState&&(identical(other.historicas, _this.historicas) || other.historicas == _this.historicas)&&const DeepCollectionEquality().equals(other.guias, _this.guias)&&const DeepCollectionEquality().equals(other.empresas, _this.empresas)&&(identical(other.empresaSeleccionada, _this.empresaSeleccionada) || other.empresaSeleccionada == _this.empresaSeleccionada)&&const DeepCollectionEquality().equals(other.cantidadPorEmpresa, _this.cantidadPorEmpresa)&&(identical(other.refrescando, _this.refrescando) || other.refrescando == _this.refrescando)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.ultimaSincronizacion, _this.ultimaSincronizacion) || other.ultimaSincronizacion == _this.ultimaSincronizacion));
}


@override
int get hashCode {
  final _this = this as GuiasState;
  return Object.hash(runtimeType,_this.historicas,const DeepCollectionEquality().hash(_this.guias),const DeepCollectionEquality().hash(_this.empresas),_this.empresaSeleccionada,const DeepCollectionEquality().hash(_this.cantidadPorEmpresa),_this.refrescando,_this.error,_this.ultimaSincronizacion);
}

@override
String toString() {
  final _this = this as GuiasState;
  return 'GuiasState(historicas: ${_this.historicas}, guias: ${_this.guias}, empresas: ${_this.empresas}, empresaSeleccionada: ${_this.empresaSeleccionada}, cantidadPorEmpresa: ${_this.cantidadPorEmpresa}, refrescando: ${_this.refrescando}, error: ${_this.error}, ultimaSincronizacion: ${_this.ultimaSincronizacion})';
}


}

/// @nodoc
abstract mixin class $GuiasStateCopyWith<$Res>  {
  factory $GuiasStateCopyWith(GuiasState value, $Res Function(GuiasState) _then) = _$GuiasStateCopyWithImpl;
@useResult
$Res call({
 bool historicas, List<Guia>? guias, List<Empresa> empresas, String? empresaSeleccionada, Map<String, int> cantidadPorEmpresa, bool refrescando, ErrorSincronizacion? error, DateTime? ultimaSincronizacion
});




}
/// @nodoc
class _$GuiasStateCopyWithImpl<$Res>
    implements $GuiasStateCopyWith<$Res> {
  _$GuiasStateCopyWithImpl(this._self, this._then);

  final GuiasState _self;
  final $Res Function(GuiasState) _then;

/// Create a copy of GuiasState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? historicas = null,Object? guias = freezed,Object? empresas = null,Object? empresaSeleccionada = freezed,Object? cantidadPorEmpresa = null,Object? refrescando = null,Object? error = freezed,Object? ultimaSincronizacion = freezed,}) {
  return _then(GuiasState(
historicas: null == historicas ? _self.historicas : historicas // ignore: cast_nullable_to_non_nullable
as bool,guias: freezed == guias ? _self.guias : guias // ignore: cast_nullable_to_non_nullable
as List<Guia>?,empresas: null == empresas ? _self.empresas : empresas // ignore: cast_nullable_to_non_nullable
as List<Empresa>,empresaSeleccionada: freezed == empresaSeleccionada ? _self.empresaSeleccionada : empresaSeleccionada // ignore: cast_nullable_to_non_nullable
as String?,cantidadPorEmpresa: null == cantidadPorEmpresa ? _self.cantidadPorEmpresa : cantidadPorEmpresa // ignore: cast_nullable_to_non_nullable
as Map<String, int>,refrescando: null == refrescando ? _self.refrescando : refrescando // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ErrorSincronizacion?,ultimaSincronizacion: freezed == ultimaSincronizacion ? _self.ultimaSincronizacion : ultimaSincronizacion // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [GuiasState].
extension GuiasStatePatterns on GuiasState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GuiasState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GuiasState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GuiasState value)  $default,){
final _that = this;
switch (_that) {
case _GuiasState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GuiasState value)?  $default,){
final _that = this;
switch (_that) {
case _GuiasState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool historicas,  List<Guia>? guias,  List<Empresa> empresas,  String? empresaSeleccionada,  Map<String, int> cantidadPorEmpresa,  bool refrescando,  ErrorSincronizacion? error,  DateTime? ultimaSincronizacion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GuiasState() when $default != null:
return $default(_that.historicas,_that.guias,_that.empresas,_that.empresaSeleccionada,_that.cantidadPorEmpresa,_that.refrescando,_that.error,_that.ultimaSincronizacion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool historicas,  List<Guia>? guias,  List<Empresa> empresas,  String? empresaSeleccionada,  Map<String, int> cantidadPorEmpresa,  bool refrescando,  ErrorSincronizacion? error,  DateTime? ultimaSincronizacion)  $default,) {final _that = this;
switch (_that) {
case _GuiasState():
return $default(_that.historicas,_that.guias,_that.empresas,_that.empresaSeleccionada,_that.cantidadPorEmpresa,_that.refrescando,_that.error,_that.ultimaSincronizacion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool historicas,  List<Guia>? guias,  List<Empresa> empresas,  String? empresaSeleccionada,  Map<String, int> cantidadPorEmpresa,  bool refrescando,  ErrorSincronizacion? error,  DateTime? ultimaSincronizacion)?  $default,) {final _that = this;
switch (_that) {
case _GuiasState() when $default != null:
return $default(_that.historicas,_that.guias,_that.empresas,_that.empresaSeleccionada,_that.cantidadPorEmpresa,_that.refrescando,_that.error,_that.ultimaSincronizacion);case _:
  return null;

}
}

}

/// @nodoc


class _GuiasState extends GuiasState {
  const _GuiasState({this.historicas = false,  List<Guia>? guias,  List<Empresa> empresas = const [], this.empresaSeleccionada,  Map<String, int> cantidadPorEmpresa = const {}, this.refrescando = false, this.error, this.ultimaSincronizacion}): _guias = guias,_empresas = empresas,_cantidadPorEmpresa = cantidadPorEmpresa,super._();
  

/// Si es la lista del historial (finalizadas y no realizadas) y no la de
/// las vigentes.
@override@JsonKey() final  bool historicas;
/// `null` hasta la primera lectura de la base local.
 final  List<Guia>? _guias;
/// `null` hasta la primera lectura de la base local.
@override List<Guia>? get guias {
  final value = _guias;
  if (value == null) return null;
  if (_guias is EqualUnmodifiableListView) return _guias;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<Empresa> _empresas;
@override@JsonKey() List<Empresa> get empresas {
  if (_empresas is EqualUnmodifiableListView) return _empresas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_empresas);
}

/// Filtro activo; `null` muestra las de todas las empresas.
@override final  String? empresaSeleccionada;
/// Guías por id de empresa, sin aplicar el filtro.
 final  Map<String, int> _cantidadPorEmpresa;
/// Guías por id de empresa, sin aplicar el filtro.
@override@JsonKey() Map<String, int> get cantidadPorEmpresa {
  if (_cantidadPorEmpresa is EqualUnmodifiableMapView) return _cantidadPorEmpresa;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_cantidadPorEmpresa);
}

@override@JsonKey() final  bool refrescando;
/// Error del último refresco; los datos locales se siguen mostrando.
@override final  ErrorSincronizacion? error;
/// `null` si nunca se refrescó con éxito.
@override final  DateTime? ultimaSincronizacion;

/// Create a copy of GuiasState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GuiasStateCopyWith<_GuiasState> get copyWith => __$GuiasStateCopyWithImpl<_GuiasState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GuiasState&&(identical(other.historicas, historicas) || other.historicas == historicas)&&const DeepCollectionEquality().equals(other.guias, _guias)&&const DeepCollectionEquality().equals(other.empresas, _empresas)&&(identical(other.empresaSeleccionada, empresaSeleccionada) || other.empresaSeleccionada == empresaSeleccionada)&&const DeepCollectionEquality().equals(other.cantidadPorEmpresa, _cantidadPorEmpresa)&&(identical(other.refrescando, refrescando) || other.refrescando == refrescando)&&(identical(other.error, error) || other.error == error)&&(identical(other.ultimaSincronizacion, ultimaSincronizacion) || other.ultimaSincronizacion == ultimaSincronizacion));
}


@override
int get hashCode {
    return Object.hash(runtimeType,historicas,const DeepCollectionEquality().hash(_guias),const DeepCollectionEquality().hash(_empresas),empresaSeleccionada,const DeepCollectionEquality().hash(_cantidadPorEmpresa),refrescando,error,ultimaSincronizacion);
}

@override
String toString() {
    return 'GuiasState(historicas: $historicas, guias: $guias, empresas: $empresas, empresaSeleccionada: $empresaSeleccionada, cantidadPorEmpresa: $cantidadPorEmpresa, refrescando: $refrescando, error: $error, ultimaSincronizacion: $ultimaSincronizacion)';
}


}

/// @nodoc
abstract mixin class _$GuiasStateCopyWith<$Res> implements $GuiasStateCopyWith<$Res> {
  factory _$GuiasStateCopyWith(_GuiasState value, $Res Function(_GuiasState) _then) = __$GuiasStateCopyWithImpl;
@override @useResult
$Res call({
 bool historicas, List<Guia>? guias, List<Empresa> empresas, String? empresaSeleccionada, Map<String, int> cantidadPorEmpresa, bool refrescando, ErrorSincronizacion? error, DateTime? ultimaSincronizacion
});




}
/// @nodoc
class __$GuiasStateCopyWithImpl<$Res>
    implements _$GuiasStateCopyWith<$Res> {
  __$GuiasStateCopyWithImpl(this._self, this._then);

  final _GuiasState _self;
  final $Res Function(_GuiasState) _then;

/// Create a copy of GuiasState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? historicas = null,Object? guias = freezed,Object? empresas = null,Object? empresaSeleccionada = freezed,Object? cantidadPorEmpresa = null,Object? refrescando = null,Object? error = freezed,Object? ultimaSincronizacion = freezed,}) {
  return _then(_GuiasState(
historicas: null == historicas ? _self.historicas : historicas // ignore: cast_nullable_to_non_nullable
as bool,guias: freezed == guias ? _self._guias : guias // ignore: cast_nullable_to_non_nullable
as List<Guia>?,empresas: null == empresas ? _self._empresas : empresas // ignore: cast_nullable_to_non_nullable
as List<Empresa>,empresaSeleccionada: freezed == empresaSeleccionada ? _self.empresaSeleccionada : empresaSeleccionada // ignore: cast_nullable_to_non_nullable
as String?,cantidadPorEmpresa: null == cantidadPorEmpresa ? _self._cantidadPorEmpresa : cantidadPorEmpresa // ignore: cast_nullable_to_non_nullable
as Map<String, int>,refrescando: null == refrescando ? _self.refrescando : refrescando // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ErrorSincronizacion?,ultimaSincronizacion: freezed == ultimaSincronizacion ? _self.ultimaSincronizacion : ultimaSincronizacion // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
