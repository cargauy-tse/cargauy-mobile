// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reloj.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Hora actual del dispositivo; en los tests se reemplaza por una fija.

@ProviderFor(reloj)
final relojProvider = RelojProvider._();

/// Hora actual del dispositivo; en los tests se reemplaza por una fija.

final class RelojProvider
    extends
        $FunctionalProvider<
          DateTime Function(),
          DateTime Function(),
          DateTime Function()
        >
    with $Provider<DateTime Function()> {
  /// Hora actual del dispositivo; en los tests se reemplaza por una fija.
  RelojProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'relojProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$relojHash();

  @$internal
  @override
  $ProviderElement<DateTime Function()> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DateTime Function() create(Ref ref) {
    return reloj(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime Function() value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime Function()>(value),
    );
  }
}

String _$relojHash() => r'614099210aea97dccb5b899b144ebf30c42577ec';
