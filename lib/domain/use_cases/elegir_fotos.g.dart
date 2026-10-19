// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'elegir_fotos.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(elegirFotos)
final elegirFotosProvider = ElegirFotosProvider._();

final class ElegirFotosProvider
    extends $FunctionalProvider<ElegirFotos, ElegirFotos, ElegirFotos>
    with $Provider<ElegirFotos> {
  ElegirFotosProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'elegirFotosProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$elegirFotosHash();

  @$internal
  @override
  $ProviderElement<ElegirFotos> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ElegirFotos create(Ref ref) {
    return elegirFotos(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ElegirFotos value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ElegirFotos>(value),
    );
  }
}

String _$elegirFotosHash() => r'6588b3ce7014344d8d62692d0cc0a699a4620875';
