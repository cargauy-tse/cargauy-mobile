// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_client.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// El token se lee del [RepositorioAuth] en cada request (con `ref.read`
/// dentro de los callbacks, para no crear un ciclo entre providers).

@ProviderFor(apiClient)
final apiClientProvider = ApiClientProvider._();

/// El token se lee del [RepositorioAuth] en cada request (con `ref.read`
/// dentro de los callbacks, para no crear un ciclo entre providers).

final class ApiClientProvider
    extends $FunctionalProvider<ApiClient, ApiClient, ApiClient>
    with $Provider<ApiClient> {
  /// El token se lee del [RepositorioAuth] en cada request (con `ref.read`
  /// dentro de los callbacks, para no crear un ciclo entre providers).
  ApiClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'apiClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$apiClientHash();

  @$internal
  @override
  $ProviderElement<ApiClient> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ApiClient create(Ref ref) {
    return apiClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ApiClient value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ApiClient>(value),
    );
  }
}

String _$apiClientHash() => r'c65d9dde0ac085e46c635235852f4f3a567a72ae';
