import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dio_provider.g.dart';

// ---------------------------------------------------------------------------
// Constants
// ---------------------------------------------------------------------------
abstract final class ApiConstants {
  static const String baseUrl = 'https://api.alameedcoffee.com/v1';
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const String _tokenKey = 'auth_access_token';
}

// ---------------------------------------------------------------------------
// Secure storage provider
// ---------------------------------------------------------------------------
@Riverpod(keepAlive: true)
FlutterSecureStorage secureStorage(Ref ref) =>
    const FlutterSecureStorage(
      aOptions: AndroidOptions(encryptedSharedPreferences: true),
    );

// ---------------------------------------------------------------------------
// Dio instance provider
//
// WHY a provider?
//   - Interceptors can call ref.read() to get the current token from another
//     provider (e.g., authTokenProvider) without passing context around.
//   - The entire Dio instance can be overridden in tests with a mock adapter.
// ---------------------------------------------------------------------------
@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final storage = ref.read(secureStorageProvider);

  final dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: ApiConstants.connectTimeout,
      receiveTimeout: ApiConstants.receiveTimeout,
      headers: {
        HttpHeaders.contentTypeHeader: 'application/json',
        HttpHeaders.acceptHeader: 'application/json',
      },
    ),
  );

  // ── Auth interceptor ─────────────────────────────────────────────────────
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await storage.read(key: ApiConstants._tokenKey);
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
      onError: (error, handler) {
        // 401 → clear token + bubble up as UnauthorizedFailure (handled in
        // repository layer via DioExceptionMapper).
        if (error.response?.statusCode == 401) {
          storage.delete(key: ApiConstants._tokenKey);
        }
        return handler.next(error);
      },
    ),
  );

  // ── Pretty logger (debug only) ───────────────────────────────────────────
  if (kDebugMode) {
    dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        compact: false,
      ),
    );
  }

  return dio;
}
