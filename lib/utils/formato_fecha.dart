/// `Hoy`, `Mañana`, `Ayer` o `16/10/2026`. Solo usa el día de [fecha].
String formatearFecha(DateTime fecha, DateTime ahora) {
  // Por días de calendario y no por Duration: los cambios de hora no
  // tienen 24 h.
  final diferencia = DateTime.utc(
    fecha.year,
    fecha.month,
    fecha.day,
  ).difference(DateTime.utc(ahora.year, ahora.month, ahora.day)).inDays;
  return switch (diferencia) {
    0 => 'Hoy',
    1 => 'Mañana',
    -1 => 'Ayer',
    _ => '${_dosDigitos(fecha.day)}/${_dosDigitos(fecha.month)}/${fecha.year}',
  };
}

/// `16/10/2026 · 11:05`, en hora local.
String formatearFechaHora(DateTime momento) {
  final local = momento.toLocal();
  return '${_dosDigitos(local.day)}/${_dosDigitos(local.month)}/${local.year}'
      ' · ${_dosDigitos(local.hour)}:${_dosDigitos(local.minute)}';
}

/// `hace instantes`, `hace 5 min`, `hace 3 h`, `hace 2 días`.
String formatearHace(DateTime momento, DateTime ahora) {
  final transcurrido = ahora.difference(momento);
  if (transcurrido.inMinutes < 1) return 'hace instantes';
  if (transcurrido.inHours < 1) return 'hace ${transcurrido.inMinutes} min';
  if (transcurrido.inDays < 1) return 'hace ${transcurrido.inHours} h';
  final dias = transcurrido.inDays;
  return dias == 1 ? 'hace 1 día' : 'hace $dias días';
}

/// `2026-10-16`, el formato de las fechas del backend. Solo usa el día de
/// [fecha].
String formatearDia(DateTime fecha) =>
    '${fecha.year}-${_dosDigitos(fecha.month)}-${_dosDigitos(fecha.day)}';

String _dosDigitos(int n) => n.toString().padLeft(2, '0');
