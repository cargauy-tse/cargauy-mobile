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

String _$ajustesViewModelHash() => r'74ceff4be7873480f3dd2877a1c61e500e30a2e1';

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
