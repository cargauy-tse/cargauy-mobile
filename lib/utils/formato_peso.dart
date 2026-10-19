/// `15000.5` → `15.000,5 kg`. Hasta 3 decimales, sin ceros de más.
String formatearPeso(double kg) {
  final partes = kg.toStringAsFixed(3).split('.');
  final entera = partes[0].replaceAllMapped(
    RegExp(r'\d(?=(\d{3})+$)'),
    (m) => '${m[0]}.',
  );
  final decimales = partes[1].replaceFirst(RegExp(r'0+$'), '');
  return decimales.isEmpty ? '$entera kg' : '$entera,$decimales kg';
}

/// `1200,5` o `1200.5` → `1200.5`. `null` si no es un número.
double? parsearPeso(String texto) =>
    double.tryParse(texto.trim().replaceAll(',', '.'));
