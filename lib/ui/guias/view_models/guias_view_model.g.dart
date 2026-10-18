// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guias_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Guías vigentes del chofer. Se leen de la base local y se refrescan al
/// abrir la pantalla, al volver a la app y con pull-to-refresh.

@ProviderFor(GuiasViewModel)
final guiasViewModelProvider = GuiasViewModelProvider._();

/// Guías vigentes del chofer. Se leen de la base local y se refrescan al
/// abrir la pantalla, al volver a la app y con pull-to-refresh.
final class GuiasViewModelProvider
    extends $NotifierProvider<GuiasViewModel, GuiasState> {
  /// Guías vigentes del chofer. Se leen de la base local y se refrescan al
  /// abrir la pantalla, al volver a la app y con pull-to-refresh.
  GuiasViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'guiasViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$guiasViewModelHash();

  @$internal
  @override
  GuiasViewModel create() => GuiasViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GuiasState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GuiasState>(value),
    );
  }
}

String _$guiasViewModelHash() => r'99f67e8e0592de2d9bfdfa44c0b9b19e59579527';

/// Guías vigentes del chofer. Se leen de la base local y se refrescan al
/// abrir la pantalla, al volver a la app y con pull-to-refresh.

abstract class _$GuiasViewModel extends $Notifier<GuiasState> {
  GuiasState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<GuiasState, GuiasState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<GuiasState, GuiasState>,
              GuiasState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
