// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repositorio_guias.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(repositorioGuias)
final repositorioGuiasProvider = RepositorioGuiasProvider._();

final class RepositorioGuiasProvider
    extends
        $FunctionalProvider<
          RepositorioGuias,
          RepositorioGuias,
          RepositorioGuias
        >
    with $Provider<RepositorioGuias> {
  RepositorioGuiasProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'repositorioGuiasProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$repositorioGuiasHash();

  @$internal
  @override
  $ProviderElement<RepositorioGuias> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RepositorioGuias create(Ref ref) {
    return repositorioGuias(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RepositorioGuias value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RepositorioGuias>(value),
    );
  }
}

String _$repositorioGuiasHash() => r'e5579c8c47dab97f793707550274e17320a74899';
