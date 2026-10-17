// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'almacenamiento_seguro.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(almacenamientoSeguro)
final almacenamientoSeguroProvider = AlmacenamientoSeguroProvider._();

final class AlmacenamientoSeguroProvider
    extends
        $FunctionalProvider<
          AlmacenamientoSeguro,
          AlmacenamientoSeguro,
          AlmacenamientoSeguro
        >
    with $Provider<AlmacenamientoSeguro> {
  AlmacenamientoSeguroProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'almacenamientoSeguroProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$almacenamientoSeguroHash();

  @$internal
  @override
  $ProviderElement<AlmacenamientoSeguro> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AlmacenamientoSeguro create(Ref ref) {
    return almacenamientoSeguro(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AlmacenamientoSeguro value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AlmacenamientoSeguro>(value),
    );
  }
}

String _$almacenamientoSeguroHash() =>
    r'9da025450dd9d1c76e476a357b4bdf4393592a0f';
