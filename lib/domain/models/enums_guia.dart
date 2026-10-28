/// Estado de una guía, con los mismos valores que el backend.
enum EstadoGuia {
  /// Le falta el vehículo y/o el chofer.
  incompleta,

  /// Lista para salir; todavía no se registró el inicio del viaje.
  pendiente,

  /// Pasó la fecha sin que se registrara el inicio.
  noRealizada,

  /// Se registró el inicio, todavía no el fin.
  enCurso,

  finalizada;

  /// Los del historial: el viaje terminó o no se hizo. No se pueden iniciar.
  static const historicos = [finalizada, noRealizada];

  /// Traduce el valor del backend; `null` si la app no lo conoce.
  static EstadoGuia? desdeCodigo(String codigo) => switch (codigo) {
    'INCOMPLETA' => incompleta,
    'PENDIENTE' => pendiente,
    'NO_REALIZADA' => noRealizada,
    'EN_CURSO' => enCurso,
    'FINALIZADA' => finalizada,
    _ => null,
  };
}

enum TipoCarga {
  general,
  granel,
  refrigerada,
  peligrosa;

  static TipoCarga? desdeCodigo(String codigo) => switch (codigo) {
    'GENERAL' => general,
    'GRANEL' => granel,
    'REFRIGERADA' => refrigerada,
    'PELIGROSA' => peligrosa,
    _ => null,
  };
}

/// Rubro de una empresa o del cliente de una guía.
enum Rubro {
  agropecuario,
  alimentos,
  combustibles,
  construccion,
  forestal,
  otro;

  static Rubro? desdeCodigo(String codigo) => switch (codigo) {
    'AGROPECUARIO' => agropecuario,
    'ALIMENTOS' => alimentos,
    'COMBUSTIBLES' => combustibles,
    'CONSTRUCCION' => construccion,
    'FORESTAL' => forestal,
    'OTRO' => otro,
    _ => null,
  };
}
