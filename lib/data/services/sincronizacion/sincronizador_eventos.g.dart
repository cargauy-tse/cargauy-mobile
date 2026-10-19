// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sincronizador_eventos.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Envía la cola al arrancar, al iniciar sesión, al volver la app al frente
/// y al recuperar la conexión (es solo una pista: lo que decide es el
/// resultado del request). Se mantiene vivo desde `App`.

@ProviderFor(sincronizadorEventos)
final sincronizadorEventosProvider = SincronizadorEventosProvider._();

/// Envía la cola al arrancar, al iniciar sesión, al volver la app al frente
/// y al recuperar la conexión (es solo una pista: lo que decide es el
/// resultado del request). Se mantiene vivo desde `App`.

final class SincronizadorEventosProvider
    extends
        $FunctionalProvider<
          SincronizadorEventos,
          SincronizadorEventos,
          SincronizadorEventos
        >
    with $Provider<SincronizadorEventos> {
  /// Envía la cola al arrancar, al iniciar sesión, al volver la app al frente
  /// y al recuperar la conexión (es solo una pista: lo que decide es el
  /// resultado del request). Se mantiene vivo desde `App`.
  SincronizadorEventosProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sincronizadorEventosProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sincronizadorEventosHash();

  @$internal
  @override
  $ProviderElement<SincronizadorEventos> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SincronizadorEventos create(Ref ref) {
    return sincronizadorEventos(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SincronizadorEventos value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SincronizadorEventos>(value),
    );
  }
}

String _$sincronizadorEventosHash() =>
    r'ca685e9b737c0485a1ed546df6b83e1e27e78b8d';

@ProviderFor(conectividad)
final conectividadProvider = ConectividadProvider._();

final class ConectividadProvider
    extends $FunctionalProvider<Connectivity, Connectivity, Connectivity>
    with $Provider<Connectivity> {
  ConectividadProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'conectividadProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$conectividadHash();

  @$internal
  @override
  $ProviderElement<Connectivity> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Connectivity create(Ref ref) {
    return conectividad(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Connectivity value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Connectivity>(value),
    );
  }
}

String _$conectividadHash() => r'b69ebf85d86d0ba7fd893fa3987b7cb83134ab73';
