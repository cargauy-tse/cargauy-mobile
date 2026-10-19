/// Tipo de un evento del viaje, con los mismos valores que el backend.
enum TipoEvento {
  /// Pasa la guía a `EN_CURSO`.
  inicio('INICIO'),
  carga('CARGA'),
  descarga('DESCARGA'),
  incidente('INCIDENTE'),

  /// Pasa la guía a `FINALIZADA`.
  fin('FIN');

  const TipoEvento(this.codigo);

  final String codigo;

  /// Traduce el valor del backend; `null` si la app no lo conoce.
  static TipoEvento? desdeCodigo(String codigo) {
    for (final tipo in values) {
      if (tipo.codigo == codigo) return tipo;
    }
    return null;
  }
}

/// En qué punto del envío al backend está un evento.
enum EstadoEnvioEvento {
  /// Guardado localmente, todavía no confirmado por el backend.
  pendiente,

  /// El backend lo tiene (lo registró la app o vino de `GET /eventos`).
  enviado,

  /// El backend lo rechazó con un 4xx: reintentarlo no sirve.
  rechazado,
}

/// Motivo por el que el backend rechazó un evento, a partir de su `codigo`.
enum TipoRechazoEvento {
  datosInvalidos,

  /// El reloj del dispositivo está adelantado más de 5 minutos.
  fechaFutura,
  guiaNoEncontrada,
  guiaIncompleta,
  viajeYaIniciado,
  viajeNoIniciado,
  viajeFinalizado,

  /// El id ya es de un evento de otra guía.
  idEnUso,

  /// Alguna foto no es una imagen, son demasiadas o el tipo no las admite.
  archivoInvalido,
  desconocido;

  static TipoRechazoEvento desdeCodigo(String? codigo) => switch (codigo) {
    'DATOS_INVALIDOS' || 'SOLICITUD_INVALIDA' => datosInvalidos,
    'FECHA_EVENTO_FUTURA' => fechaFutura,
    'GUIA_NO_ENCONTRADA' => guiaNoEncontrada,
    'GUIA_INCOMPLETA' => guiaIncompleta,
    'VIAJE_YA_INICIADO' => viajeYaIniciado,
    'VIAJE_NO_INICIADO' => viajeNoIniciado,
    'VIAJE_FINALIZADO' => viajeFinalizado,
    'ID_EVENTO_EN_USO' => idEnUso,
    'ARCHIVOS_NO_PERMITIDOS' ||
    'DEMASIADOS_ARCHIVOS' ||
    'ARCHIVO_NO_IMAGEN' => archivoInvalido,
    _ => desconocido,
  };
}
