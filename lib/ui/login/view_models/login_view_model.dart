import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/repositories/repositorio_auth.dart';
import '../../../domain/models/error_autenticacion.dart';
import '../../../utils/result.dart';

part 'login_view_model.freezed.dart';
part 'login_view_model.g.dart';

@freezed
abstract class LoginState with _$LoginState {
  const factory LoginState({
    @Default(false) bool cargando,
    String? mensajeError,
  }) = _LoginState;
}

/// ViewModel del login con ID Uruguay (gub.uy). Al iniciar sesión con éxito
/// no hace nada más: el router redirige al home.
@riverpod
class LoginViewModel extends _$LoginViewModel {
  @override
  LoginState build() => const LoginState();

  Future<void> iniciarSesion() async {
    if (state.cargando) return;
    state = const LoginState(cargando: true);

    final resultado = await ref.read(repositorioAuthProvider).iniciarSesion();
    if (!ref.mounted) return;

    state = switch (resultado) {
      Ok() => const LoginState(),
      Error(:final error) => LoginState(mensajeError: _mensaje(error)),
    };
  }

  static String? _mensaje(Exception error) {
    if (error is! ErrorAutenticacion) return _mensajeGenerico;
    return switch (error.tipo) {
      TipoErrorAutenticacion.cancelado => null,
      TipoErrorAutenticacion.rechazadoEnGubuy =>
        'Cancelaste el ingreso con ID Uruguay.',
      TipoErrorAutenticacion.fallido =>
        'No se pudo completar el ingreso o tardó demasiado. Intentá de nuevo.',
      TipoErrorAutenticacion.servicioNoDisponible =>
        'Un servicio externo no está disponible. Intentá más tarde.',
      TipoErrorAutenticacion.sinRolChofer =>
        'Tu cuenta no está habilitada como chofer.',
      TipoErrorAutenticacion.usuarioDadoDeBaja =>
        'Tu cuenta está dada de baja.',
      TipoErrorAutenticacion.menorDeEdad =>
        'Solo pueden registrarse personas mayores de edad.',
      TipoErrorAutenticacion.datosNoDisponibles =>
        'No se pudieron obtener tus datos de registro.',
      TipoErrorAutenticacion.ticketInvalido =>
        'El ingreso expiró. Intentá de nuevo.',
      TipoErrorAutenticacion.sinConexion => 'No hay conexión con el servidor. Revisá tu conexión e intentá de nuevo.',
      TipoErrorAutenticacion.desconocido => _mensajeGenerico,
    };
  }

  static const _mensajeGenerico =
      'Ocurrió un error al ingresar. Intentá de nuevo.';
}
