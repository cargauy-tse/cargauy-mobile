// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'navegador_auth.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(navegadorAuth)
final navegadorAuthProvider = NavegadorAuthProvider._();

final class NavegadorAuthProvider
    extends $FunctionalProvider<NavegadorAuth, NavegadorAuth, NavegadorAuth>
    with $Provider<NavegadorAuth> {
  NavegadorAuthProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'navegadorAuthProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$navegadorAuthHash();

  @$internal
  @override
  $ProviderElement<NavegadorAuth> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NavegadorAuth create(Ref ref) {
    return navegadorAuth(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NavegadorAuth value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NavegadorAuth>(value),
    );
  }
}

String _$navegadorAuthHash() => r'da2e40d75fea90ca7161e4657333c9c7b8ecb740';
