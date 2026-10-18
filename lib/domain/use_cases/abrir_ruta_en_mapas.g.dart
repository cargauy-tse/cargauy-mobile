// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'abrir_ruta_en_mapas.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(abrirRutaEnMapas)
final abrirRutaEnMapasProvider = AbrirRutaEnMapasProvider._();

final class AbrirRutaEnMapasProvider
    extends
        $FunctionalProvider<
          AbrirRutaEnMapas,
          AbrirRutaEnMapas,
          AbrirRutaEnMapas
        >
    with $Provider<AbrirRutaEnMapas> {
  AbrirRutaEnMapasProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'abrirRutaEnMapasProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$abrirRutaEnMapasHash();

  @$internal
  @override
  $ProviderElement<AbrirRutaEnMapas> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AbrirRutaEnMapas create(Ref ref) {
    return abrirRutaEnMapas(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AbrirRutaEnMapas value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AbrirRutaEnMapas>(value),
    );
  }
}

String _$abrirRutaEnMapasHash() => r'94c288d58a5ce579ce688c39812b1feab98e320b';
