import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/repositories/repositorio_auth.dart';
import '../../../data/repositories/repositorio_eventos.dart';

part 'ajustes_view_model.freezed.dart';
part 'ajustes_view_model.g.dart';

/// Datos del usuario ya formateados para mostrar.
@freezed
abstract class AjustesState with _$AjustesState {
  const factory AjustesState({
    required String nombreCompleto,
    required String iniciales,
    required String ci,
    required String rol,
  }) = _AjustesState;
}

/// `null` mientras no hay sesión (p. ej. justo después del logout, antes de
/// que el router redirija).
@riverpod
class AjustesViewModel extends _$AjustesViewModel {
  @override
  AjustesState? build() {
    final sesion = ref.watch(repositorioAuthProvider).sesionActual;
    if (sesion == null) return null;
    return AjustesState(
      nombreCompleto: '${sesion.nombre} ${sesion.apellido}',
      iniciales: [
        sesion.nombre,
        sesion.apellido,
      ].where((p) => p.isNotEmpty).map((p) => p[0].toUpperCase()).join(),
      ci: formatearCi(sesion.ci),
      rol: formatearRol(sesion.rol),
    );
  }

  /// Eventos que se perderían al cerrar sesión (pendientes o rechazados).
  Future<int> contarEventosSinEnviar() =>
      ref.read(repositorioEventosProvider).contarNoEnviados();

  /// Logout local; el router redirige al login.
  Future<void> cerrarSesion() =>
      ref.read(repositorioAuthProvider).cerrarSesion();
}

/// Versión de la app tal como figura en `pubspec.yaml` (sin el build number).
@Riverpod(keepAlive: true)
Future<String> versionApp(Ref ref) async =>
    (await PackageInfo.fromPlatform()).version;

/// `12345678` → `1.234.567-8`. Si no son solo dígitos se devuelve tal cual.
@visibleForTesting
String formatearCi(String ci) {
  if (!RegExp(r'^\d{2,}$').hasMatch(ci)) return ci;
  final cuerpo = ci.substring(0, ci.length - 1);
  final verificador = ci[ci.length - 1];
  final agrupado = cuerpo.replaceAllMapped(
    RegExp(r'\d(?=(\d{3})+$)'),
    (m) => '${m[0]}.',
  );
  return '$agrupado-$verificador';
}

/// `CHOFER` → `Chofer`, `ADMIN_EMPRESA` → `Admin empresa`.
@visibleForTesting
String formatearRol(String rol) {
  final texto = rol.replaceAll('_', ' ').toLowerCase();
  return texto.isEmpty ? texto : texto[0].toUpperCase() + texto.substring(1);
}
