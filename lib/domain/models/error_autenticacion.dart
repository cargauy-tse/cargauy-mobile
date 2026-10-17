/// Motivo por el que falló un inicio de sesión con gub.uy.
enum TipoErrorAutenticacion {
  /// El usuario cerró el navegador: se vuelve al login sin mostrar nada.
  cancelado,

  /// El usuario canceló o rechazó el acceso en gub.uy.
  rechazadoEnGubuy,

  /// El login falló o demoró demasiado.
  fallido,

  /// gub.uy o la PDI no están disponibles.
  servicioNoDisponible,

  /// La cuenta no está habilitada como chofer.
  sinRolChofer,

  usuarioDadoDeBaja,
  menorDeEdad,

  /// No se pudieron obtener los datos de registro del usuario.
  datosNoDisponibles,

  /// El ticket expiró, ya se usó o el verifier no coincide.
  ticketInvalido,

  /// No se pudo contactar al backend.
  sinConexion,

  desconocido;

  /// Traduce un `codigo` de error del backend. Los códigos que la app no
  /// conoce se tratan como [desconocido].
  static TipoErrorAutenticacion desdeCodigo(String codigo) => switch (codigo) {
    'GUBUY_CANCELADO' => rechazadoEnGubuy,
    'GUBUY_ERROR' ||
    'GUBUY_ESTADO_INVALIDO' ||
    'GUBUY_TOKEN_INVALIDO' ||
    'GUBUY_CODIGO_RECHAZADO' => fallido,
    'GUBUY_NO_DISPONIBLE' || 'PDI_NO_DISPONIBLE' => servicioNoDisponible,
    'USUARIO_SIN_ROLES' ||
    'ROL_NO_ASIGNADO' ||
    'ROL_NO_PERMITIDO_GUBUY' ||
    'ROL_REQUERIDO' => sinRolChofer,
    'USUARIO_DADO_DE_BAJA' => usuarioDadoDeBaja,
    'MENOR_DE_EDAD' => menorDeEdad,
    'EMAIL_REQUERIDO' || 'PERSONA_NO_ENCONTRADA' => datosNoDisponibles,
    'GUBUY_TICKET_INVALIDO' => ticketInvalido,
    _ => desconocido,
  };
}

class ErrorAutenticacion implements Exception {
  const ErrorAutenticacion(this.tipo);

  final TipoErrorAutenticacion tipo;

  @override
  String toString() => 'ErrorAutenticacion(${tipo.name})';
}
