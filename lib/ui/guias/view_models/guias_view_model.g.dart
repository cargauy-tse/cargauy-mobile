// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guias_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Guías vigentes del chofer o, si [historicas], su historial. Se leen de la
/// base local y se refrescan (las dos listas juntas) al abrir la pantalla, al
/// volver a la app y con pull-to-refresh.

@ProviderFor(GuiasViewModel)
final guiasViewModelProvider = GuiasViewModelFamily._();

/// Guías vigentes del chofer o, si [historicas], su historial. Se leen de la
/// base local y se refrescan (las dos listas juntas) al abrir la pantalla, al
/// volver a la app y con pull-to-refresh.
final class GuiasViewModelProvider
    extends $NotifierProvider<GuiasViewModel, GuiasState> {
  /// Guías vigentes del chofer o, si [historicas], su historial. Se leen de la
  /// base local y se refrescan (las dos listas juntas) al abrir la pantalla, al
  /// volver a la app y con pull-to-refresh.
  GuiasViewModelProvider._({
    required GuiasViewModelFamily super.from,
    required bool super.argument,
  }) : super(
         retry: null,
         name: r'guiasViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$guiasViewModelHash();

  @override
  String toString() {
    return r'guiasViewModelProvider'
        ''
        '($argument)';
  }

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

  @override
  bool operator ==(Object other) {
    return other is GuiasViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$guiasViewModelHash() => r'd27bac072c51ebcda41f23d5d378a593edb4befa';

/// Guías vigentes del chofer o, si [historicas], su historial. Se leen de la
/// base local y se refrescan (las dos listas juntas) al abrir la pantalla, al
/// volver a la app y con pull-to-refresh.

final class GuiasViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          GuiasViewModel,
          GuiasState,
          GuiasState,
          GuiasState,
          bool
        > {
  GuiasViewModelFamily._()
    : super(
        retry: null,
        name: r'guiasViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Guías vigentes del chofer o, si [historicas], su historial. Se leen de la
  /// base local y se refrescan (las dos listas juntas) al abrir la pantalla, al
  /// volver a la app y con pull-to-refresh.

  GuiasViewModelProvider call({required bool historicas}) =>
      GuiasViewModelProvider._(argument: historicas, from: this);

  @override
  String toString() => r'guiasViewModelProvider';
}

/// Guías vigentes del chofer o, si [historicas], su historial. Se leen de la
/// base local y se refrescan (las dos listas juntas) al abrir la pantalla, al
/// volver a la app y con pull-to-refresh.

abstract class _$GuiasViewModel extends $Notifier<GuiasState> {
  late final _$args = ref.$arg as bool;
  bool get historicas => _$args;

  GuiasState build({required bool historicas});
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
    return element.handleCreate(ref, () => build(historicas: _$args));
  }
}
