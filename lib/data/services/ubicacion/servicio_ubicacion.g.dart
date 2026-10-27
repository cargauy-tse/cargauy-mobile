// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'servicio_ubicacion.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(servicioUbicacion)
final servicioUbicacionProvider = ServicioUbicacionProvider._();

final class ServicioUbicacionProvider
    extends
        $FunctionalProvider<
          ServicioUbicacion,
          ServicioUbicacion,
          ServicioUbicacion
        >
    with $Provider<ServicioUbicacion> {
  ServicioUbicacionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'servicioUbicacionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$servicioUbicacionHash();

  @$internal
  @override
  $ProviderElement<ServicioUbicacion> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ServicioUbicacion create(Ref ref) {
    return servicioUbicacion(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ServicioUbicacion value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ServicioUbicacion>(value),
    );
  }
}

String _$servicioUbicacionHash() => r'8f6e08e723c217c635d979234349e612551ae303';
