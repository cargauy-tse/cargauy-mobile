import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'reloj.g.dart';

/// Hora actual del dispositivo; en los tests se reemplaza por una fija.
@Riverpod(keepAlive: true)
DateTime Function() reloj(Ref ref) => DateTime.now;
