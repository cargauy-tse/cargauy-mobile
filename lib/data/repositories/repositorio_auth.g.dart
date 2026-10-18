// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repositorio_auth.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(repositorioAuth)
final repositorioAuthProvider = RepositorioAuthProvider._();

final class RepositorioAuthProvider
    extends
        $FunctionalProvider<RepositorioAuth, RepositorioAuth, RepositorioAuth>
    with $Provider<RepositorioAuth> {
  RepositorioAuthProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'repositorioAuthProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$repositorioAuthHash();

  @$internal
  @override
  $ProviderElement<RepositorioAuth> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RepositorioAuth create(Ref ref) {
    return repositorioAuth(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RepositorioAuth value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RepositorioAuth>(value),
    );
  }
}

String _$repositorioAuthHash() => r'bc9659cfe79b3ed47b82beed0e80f000891d3935';
