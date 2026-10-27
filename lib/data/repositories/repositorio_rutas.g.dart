// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repositorio_rutas.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(repositorioRutas)
final repositorioRutasProvider = RepositorioRutasProvider._();

final class RepositorioRutasProvider
    extends
        $FunctionalProvider<
          RepositorioRutas,
          RepositorioRutas,
          RepositorioRutas
        >
    with $Provider<RepositorioRutas> {
  RepositorioRutasProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'repositorioRutasProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$repositorioRutasHash();

  @$internal
  @override
  $ProviderElement<RepositorioRutas> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RepositorioRutas create(Ref ref) {
    return repositorioRutas(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RepositorioRutas value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RepositorioRutas>(value),
    );
  }
}

String _$repositorioRutasHash() => r'17d49c60762eeafc9ae73d283eba7b9d0e00af32';
