// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repositorio_empresas.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(repositorioEmpresas)
final repositorioEmpresasProvider = RepositorioEmpresasProvider._();

final class RepositorioEmpresasProvider
    extends
        $FunctionalProvider<
          RepositorioEmpresas,
          RepositorioEmpresas,
          RepositorioEmpresas
        >
    with $Provider<RepositorioEmpresas> {
  RepositorioEmpresasProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'repositorioEmpresasProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$repositorioEmpresasHash();

  @$internal
  @override
  $ProviderElement<RepositorioEmpresas> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RepositorioEmpresas create(Ref ref) {
    return repositorioEmpresas(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RepositorioEmpresas value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RepositorioEmpresas>(value),
    );
  }
}

String _$repositorioEmpresasHash() =>
    r'bebd7e9bf235d7bd6cc5a267d166027385a1ce1a';
