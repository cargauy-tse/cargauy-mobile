// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repositorio_eventos.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(repositorioEventos)
final repositorioEventosProvider = RepositorioEventosProvider._();

final class RepositorioEventosProvider
    extends
        $FunctionalProvider<
          RepositorioEventos,
          RepositorioEventos,
          RepositorioEventos
        >
    with $Provider<RepositorioEventos> {
  RepositorioEventosProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'repositorioEventosProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$repositorioEventosHash();

  @$internal
  @override
  $ProviderElement<RepositorioEventos> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RepositorioEventos create(Ref ref) {
    return repositorioEventos(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RepositorioEventos value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RepositorioEventos>(value),
    );
  }
}

String _$repositorioEventosHash() =>
    r'6c512bcb4e542505daccd186abad52efb7b2e341';
