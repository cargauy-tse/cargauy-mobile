// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repositorio_vehiculos.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(repositorioVehiculos)
final repositorioVehiculosProvider = RepositorioVehiculosProvider._();

final class RepositorioVehiculosProvider
    extends
        $FunctionalProvider<
          RepositorioVehiculos,
          RepositorioVehiculos,
          RepositorioVehiculos
        >
    with $Provider<RepositorioVehiculos> {
  RepositorioVehiculosProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'repositorioVehiculosProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$repositorioVehiculosHash();

  @$internal
  @override
  $ProviderElement<RepositorioVehiculos> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RepositorioVehiculos create(Ref ref) {
    return repositorioVehiculos(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RepositorioVehiculos value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RepositorioVehiculos>(value),
    );
  }
}

String _$repositorioVehiculosHash() =>
    r'c496bd71471dc664e19b70683705bf7ea8e3ad96';
