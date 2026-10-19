// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ajustes_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// `null` mientras no hay sesión (p. ej. justo después del logout, antes de
/// que el router redirija).

@ProviderFor(AjustesViewModel)
final ajustesViewModelProvider = AjustesViewModelProvider._();

/// `null` mientras no hay sesión (p. ej. justo después del logout, antes de
/// que el router redirija).
final class AjustesViewModelProvider
    extends $NotifierProvider<AjustesViewModel, AjustesState?> {
  /// `null` mientras no hay sesión (p. ej. justo después del logout, antes de
  /// que el router redirija).
  AjustesViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ajustesViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ajustesViewModelHash();

  @$internal
  @override
  AjustesViewModel create() => AjustesViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AjustesState? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AjustesState?>(value),
    );
  }
}

String _$ajustesViewModelHash() => r'b546816dd1d8caeb1a8c48a00e3ea88bf078ae9e';

/// `null` mientras no hay sesión (p. ej. justo después del logout, antes de
/// que el router redirija).

abstract class _$AjustesViewModel extends $Notifier<AjustesState?> {
  AjustesState? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AjustesState?, AjustesState?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AjustesState?, AjustesState?>,
              AjustesState?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Versión de la app tal como figura en `pubspec.yaml` (sin el build number).

@ProviderFor(versionApp)
final versionAppProvider = VersionAppProvider._();

/// Versión de la app tal como figura en `pubspec.yaml` (sin el build number).

final class VersionAppProvider
    extends $FunctionalProvider<AsyncValue<String>, String, FutureOr<String>>
    with $FutureModifier<String>, $FutureProvider<String> {
  /// Versión de la app tal como figura en `pubspec.yaml` (sin el build number).
  VersionAppProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'versionAppProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$versionAppHash();

  @$internal
  @override
  $FutureProviderElement<String> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<String> create(Ref ref) {
    return versionApp(ref);
  }
}

String _$versionAppHash() => r'81c447200c6e313cff7c4d1305aa9d08f0fcad9b';
