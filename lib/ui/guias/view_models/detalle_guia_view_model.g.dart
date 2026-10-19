// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'detalle_guia_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Una guía con su vehículo y sus eventos. Se leen de la base local; el
/// vehículo y los eventos se refrescan al abrir la pantalla.

@ProviderFor(DetalleGuiaViewModel)
final detalleGuiaViewModelProvider = DetalleGuiaViewModelFamily._();

/// Una guía con su vehículo y sus eventos. Se leen de la base local; el
/// vehículo y los eventos se refrescan al abrir la pantalla.
final class DetalleGuiaViewModelProvider
    extends $NotifierProvider<DetalleGuiaViewModel, DetalleGuiaState> {
  /// Una guía con su vehículo y sus eventos. Se leen de la base local; el
  /// vehículo y los eventos se refrescan al abrir la pantalla.
  DetalleGuiaViewModelProvider._({
    required DetalleGuiaViewModelFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'detalleGuiaViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$detalleGuiaViewModelHash();

  @override
  String toString() {
    return r'detalleGuiaViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  DetalleGuiaViewModel create() => DetalleGuiaViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DetalleGuiaState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DetalleGuiaState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is DetalleGuiaViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$detalleGuiaViewModelHash() =>
    r'fd363295044e3d0e46c6c87af6eca555caaba48a';

/// Una guía con su vehículo y sus eventos. Se leen de la base local; el
/// vehículo y los eventos se refrescan al abrir la pantalla.

final class DetalleGuiaViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          DetalleGuiaViewModel,
          DetalleGuiaState,
          DetalleGuiaState,
          DetalleGuiaState,
          String
        > {
  DetalleGuiaViewModelFamily._()
    : super(
        retry: null,
        name: r'detalleGuiaViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Una guía con su vehículo y sus eventos. Se leen de la base local; el
  /// vehículo y los eventos se refrescan al abrir la pantalla.

  DetalleGuiaViewModelProvider call(String guiaId) =>
      DetalleGuiaViewModelProvider._(argument: guiaId, from: this);

  @override
  String toString() => r'detalleGuiaViewModelProvider';
}

/// Una guía con su vehículo y sus eventos. Se leen de la base local; el
/// vehículo y los eventos se refrescan al abrir la pantalla.

abstract class _$DetalleGuiaViewModel extends $Notifier<DetalleGuiaState> {
  late final _$args = ref.$arg as String;
  String get guiaId => _$args;

  DetalleGuiaState build(String guiaId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DetalleGuiaState, DetalleGuiaState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DetalleGuiaState, DetalleGuiaState>,
              DetalleGuiaState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
