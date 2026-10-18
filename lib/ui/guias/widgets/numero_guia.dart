/// Primer bloque del UUID, en mayúsculas.
// TODO(guias): mostrar el número de guía cuando el backend lo tenga.
String numeroGuia(String id) => id.split('-').first.toUpperCase();
