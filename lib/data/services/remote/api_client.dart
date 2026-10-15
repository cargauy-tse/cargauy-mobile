import 'package:dio/dio.dart';

import '../../../config/env.dart';

/// HTTP client for the CargaUY backend.
///
/// Only used by repositories / the sync process — the UI reads from the
/// local database, never directly from the network.
class ApiClient {
  ApiClient({Dio? dio, String? baseUrl})
    : dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: baseUrl ?? Env.apiBaseUrl,
              connectTimeout: const Duration(seconds: 10),
              receiveTimeout: const Duration(seconds: 20),
              contentType: Headers.jsonContentType,
            ),
          );

  final Dio dio;

  // Add interceptors (auth token, logging, retries) through `dio.interceptors`.
}
