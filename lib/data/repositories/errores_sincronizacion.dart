import 'package:dio/dio.dart';

import '../../domain/models/error_sincronizacion.dart';

/// Clasifica el error de un request de lectura. El 401 ya lo maneja el
/// `InterceptorAutenticacion` (cierra la sesión), así que acá es uno más.
TipoErrorSincronizacion tipoErrorSincronizacion(DioException e) =>
    switch (e.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.connectionError => TipoErrorSincronizacion.sinConexion,
      DioExceptionType.badResponse when (e.response?.statusCode ?? 0) >= 500 =>
        TipoErrorSincronizacion.servidor,
      _ => TipoErrorSincronizacion.desconocido,
    };
