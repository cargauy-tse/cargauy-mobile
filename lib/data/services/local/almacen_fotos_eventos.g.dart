// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'almacen_fotos_eventos.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(almacenFotosEventos)
final almacenFotosEventosProvider = AlmacenFotosEventosProvider._();

final class AlmacenFotosEventosProvider
    extends
        $FunctionalProvider<
          AlmacenFotosEventos,
          AlmacenFotosEventos,
          AlmacenFotosEventos
        >
    with $Provider<AlmacenFotosEventos> {
  AlmacenFotosEventosProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'almacenFotosEventosProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$almacenFotosEventosHash();

  @$internal
  @override
  $ProviderElement<AlmacenFotosEventos> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AlmacenFotosEventos create(Ref ref) {
    return almacenFotosEventos(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AlmacenFotosEventos value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AlmacenFotosEventos>(value),
    );
  }
}

String _$almacenFotosEventosHash() =>
    r'68d25d69d1361523fd9e6d7dc3490f8cb4ee9d94';
