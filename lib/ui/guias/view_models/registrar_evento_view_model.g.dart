// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registrar_evento_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Formulario de la hoja para registrar un evento durante el viaje (carga,
/// descarga o incidente). Los campos de texto quedan en el widget.

@ProviderFor(RegistrarEventoViewModel)
final registrarEventoViewModelProvider = RegistrarEventoViewModelFamily._();

/// Formulario de la hoja para registrar un evento durante el viaje (carga,
/// descarga o incidente). Los campos de texto quedan en el widget.
final class RegistrarEventoViewModelProvider
    extends $NotifierProvider<RegistrarEventoViewModel, RegistrarEventoState> {
  /// Formulario de la hoja para registrar un evento durante el viaje (carga,
  /// descarga o incidente). Los campos de texto quedan en el widget.
  RegistrarEventoViewModelProvider._({
    required RegistrarEventoViewModelFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'registrarEventoViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$registrarEventoViewModelHash();

  @override
  String toString() {
    return r'registrarEventoViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  RegistrarEventoViewModel create() => RegistrarEventoViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RegistrarEventoState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RegistrarEventoState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is RegistrarEventoViewModelProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$registrarEventoViewModelHash() =>
    r'33b0ab73cae56bef50b695d05dd2e46387f84992';

/// Formulario de la hoja para registrar un evento durante el viaje (carga,
/// descarga o incidente). Los campos de texto quedan en el widget.

final class RegistrarEventoViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          RegistrarEventoViewModel,
          RegistrarEventoState,
          RegistrarEventoState,
          RegistrarEventoState,
          String
        > {
  RegistrarEventoViewModelFamily._()
    : super(
        retry: null,
        name: r'registrarEventoViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Formulario de la hoja para registrar un evento durante el viaje (carga,
  /// descarga o incidente). Los campos de texto quedan en el widget.

  RegistrarEventoViewModelProvider call(String guiaId) =>
      RegistrarEventoViewModelProvider._(argument: guiaId, from: this);

  @override
  String toString() => r'registrarEventoViewModelProvider';
}

/// Formulario de la hoja para registrar un evento durante el viaje (carga,
/// descarga o incidente). Los campos de texto quedan en el widget.

abstract class _$RegistrarEventoViewModel
    extends $Notifier<RegistrarEventoState> {
  late final _$args = ref.$arg as String;
  String get guiaId => _$args;

  RegistrarEventoState build(String guiaId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<RegistrarEventoState, RegistrarEventoState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<RegistrarEventoState, RegistrarEventoState>,
              RegistrarEventoState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
