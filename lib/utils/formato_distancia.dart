/// `512.347` → `512,3 km`; `1234.56` → `1.234,6 km`. Con un decimal, sin
/// ceros de más.
String formatearDistancia(double km) {
  final partes = km.toStringAsFixed(1).split('.');
  final entera = partes[0].replaceAllMapped(
    RegExp(r'\d(?=(\d{3})+$)'),
    (m) => '${m[0]}.',
  );
  return partes[1] == '0' ? '$entera km' : '$entera,${partes[1]} km';
}
