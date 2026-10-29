// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ubicacion_mapa_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Si el mapa puede mostrar la ubicación del dispositivo. Pide el permiso al
/// abrir el mapa si todavía no se pidió.

@ProviderFor(ubicacionEnMapa)
final ubicacionEnMapaProvider = UbicacionEnMapaProvider._();

/// Si el mapa puede mostrar la ubicación del dispositivo. Pide el permiso al
/// abrir el mapa si todavía no se pidió.

final class UbicacionEnMapaProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, FutureOr<bool>>
    with $FutureModifier<bool>, $FutureProvider<bool> {
  /// Si el mapa puede mostrar la ubicación del dispositivo. Pide el permiso al
  /// abrir el mapa si todavía no se pidió.
  UbicacionEnMapaProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ubicacionEnMapaProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ubicacionEnMapaHash();

  @$internal
  @override
  $FutureProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<bool> create(Ref ref) {
    return ubicacionEnMapa(ref);
  }
}

String _$ubicacionEnMapaHash() => r'c75dc1d64127af732b6394fbb3e516b8f80e52c2';
