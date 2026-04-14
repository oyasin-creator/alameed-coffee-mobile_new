import 'package:dio/dio.dart';

import 'package:alameed_coffee_mobile_new/core/error/failures.dart';

/// Converts a raw [DioException] into a typed domain [Failure].
///
/// This mapper lives in the [data] layer — the [domain] layer never imports
/// Dio. Repositories call this helper inside their catch blocks so that only
/// [Failure] values escape into the domain.
abstract final class DioExceptionMapper {
  static Failure toFailure(DioException e) {
    return switch (e.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.connectionError =>
        const Failure.network(),

      DioExceptionType.badResponse => _fromResponse(e.response),

      DioExceptionType.cancel => Failure.unknown(error: e),

      _ => Failure.unknown(
          error: e,
          stackTrace: e.stackTrace,
        ),
    };
  }

  static Failure _fromResponse(Response<dynamic>? response) {
    final statusCode = response?.statusCode;

    if (statusCode == 401) return const Failure.unauthorized();

    // Extract a `message` field from the API error body if available.
    final dynamic body = response?.data;
    final bodyMap = body is Map<String, dynamic> ? body : null;
    final String message = (bodyMap != null && bodyMap.containsKey('message'))
        ? bodyMap['message'].toString()
        : 'Server error ($statusCode)';

    return Failure.server(message: message, statusCode: statusCode);
  }
}
