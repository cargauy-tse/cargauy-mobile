// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// ViewModel del login con ID Uruguay (gub.uy). Al iniciar sesión con éxito
/// no hace nada más: el router redirige al home.

@ProviderFor(LoginViewModel)
final loginViewModelProvider = LoginViewModelProvider._();

/// ViewModel del login con ID Uruguay (gub.uy). Al iniciar sesión con éxito
/// no hace nada más: el router redirige al home.
final class LoginViewModelProvider
    extends $NotifierProvider<LoginViewModel, LoginState> {
  /// ViewModel del login con ID Uruguay (gub.uy). Al iniciar sesión con éxito
  /// no hace nada más: el router redirige al home.
  LoginViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loginViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loginViewModelHash();

  @$internal
  @override
  LoginViewModel create() => LoginViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LoginState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LoginState>(value),
    );
  }
}

String _$loginViewModelHash() => r'5f0c01b6c7cd8908fcbcfea4c6d31b96a817bb2d';

/// ViewModel del login con ID Uruguay (gub.uy). Al iniciar sesión con éxito
/// no hace nada más: el router redirige al home.

abstract class _$LoginViewModel extends $Notifier<LoginState> {
  LoginState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LoginState, LoginState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LoginState, LoginState>,
              LoginState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
