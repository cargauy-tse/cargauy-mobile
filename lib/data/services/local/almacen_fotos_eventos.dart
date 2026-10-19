import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'almacen_fotos_eventos.g.dart';

@Riverpod(keepAlive: true)
AlmacenFotosEventos almacenFotosEventos(Ref ref) =>
    AlmacenFotosEventos(directorioBase: getApplicationSupportDirectory);

/// Fotos de los incidentes en cola, en `<soporte>/eventos/<eventoId>/`. Las
/// rutas que devuelve son relativas al directorio de soporte: en iOS la
/// absoluta cambia entre actualizaciones de la app.
class AlmacenFotosEventos {
  AlmacenFotosEventos({required this._directorioBase});

  final Future<Directory> Function() _directorioBase;

  static const _carpeta = 'eventos';

  /// Copia [temporales] (las del selector de fotos, que el sistema puede
  /// borrar) y devuelve las rutas relativas, en el mismo orden.
  Future<List<String>> guardar(String eventoId, List<String> temporales) async {
    if (temporales.isEmpty) return const [];
    final base = await _directorioBase();
    final relativas = <String>[];
    try {
      for (final (i, temporal) in temporales.indexed) {
        final relativa = '$_carpeta/$eventoId/$i${_extension(temporal)}';
        final destino = File('${base.path}/$relativa');
        await destino.parent.create(recursive: true);
        await File(temporal).copy(destino.path);
        relativas.add(relativa);
        // La copia puede conservar la fecha del original; [borrarHuerfanas]
        // usa esta para no borrarla antes de guardar el evento.
        await destino.setLastModified(DateTime.now());
      }
    } on FileSystemException {
      await borrar(relativas);
      rethrow;
    }
    return relativas;
  }

  Future<List<String>> rutasAbsolutas(List<String> relativas) async {
    final base = await _directorioBase();
    return [for (final r in relativas) '${base.path}/$r'];
  }

  /// Borra los archivos y las carpetas que quedan vacías. No falla si alguno
  /// ya no está.
  Future<void> borrar(List<String> relativas) async {
    if (relativas.isEmpty) return;
    final base = await _directorioBase();
    for (final relativa in relativas) {
      final archivo = File('${base.path}/$relativa');
      try {
        await archivo.delete();
      } on FileSystemException {
        // Ya estaba borrado.
      }
      try {
        // Solo si quedó vacía.
        await archivo.parent.delete();
      } on FileSystemException {
        // Todavía tiene fotos.
      }
    }
  }

  /// Borra lo que no está en [enUso]: quedan huérfanas si la app se cierra a
  /// mitad de un registro o al cerrar sesión, que borra solo la base. Respeta
  /// las de los últimos minutos, que pueden ser de un registro en curso
  /// (se copian antes de guardar el evento).
  Future<void> borrarHuerfanas(Set<String> enUso, {DateTime? ahora}) async {
    final base = await _directorioBase();
    final carpeta = Directory('${base.path}/$_carpeta');
    if (!await carpeta.exists()) return;
    final limite = (ahora ?? DateTime.now()).subtract(
      const Duration(minutes: 10),
    );
    final sobrantes = <String>[];
    await for (final entidad in carpeta.list(recursive: true)) {
      if (entidad is! File) continue;
      final relativa = entidad.path.substring(base.path.length + 1);
      if (enUso.contains(relativa)) continue;
      if ((await entidad.lastModified()).isBefore(limite)) {
        sobrantes.add(relativa);
      }
    }
    await borrar(sobrantes);
  }

  static String _extension(String ruta) {
    final nombre = ruta.split(Platform.pathSeparator).last;
    final punto = nombre.lastIndexOf('.');
    return punto <= 0 ? '' : nombre.substring(punto).toLowerCase();
  }
}
