import 'package:freezed_annotation/freezed_annotation.dart';

part 'failures.freezed.dart';

/// Sealed domain-level failure hierarchy.
///
/// In freezed v3, sealed classes are declared with [sealed] keyword directly.
/// The subclasses implement [Failure] and are pattern-matched exhaustively
/// via Dart 3 switch expressions:
///
/// ```dart
/// switch (failure) {
///   case ServerFailure(:final message)       => showServerError(message),
///   case NetworkFailure()                    => showOfflineBanner(),
///   case CacheFailure(:final message)        => showCacheError(message),
///   case UnauthorizedFailure()               => router.go(AppRoutes.login),
///   case UnknownFailure()                    => log.e('Unknown error'),
/// }
/// ```
@freezed
sealed class Failure with _$Failure {
  /// The remote API returned a non-2xx status or a parsing error occurred.
  const factory Failure.server({
    required String message,
    int? statusCode,
  }) = ServerFailure;

  /// No internet connection or the server was unreachable.
  const factory Failure.network({
    @Default('No internet connection') String message,
  }) = NetworkFailure;

  /// Reading from or writing to local storage failed.
  const factory Failure.cache({
    required String message,
  }) = CacheFailure;

  /// The user's session has expired or they are not authenticated.
  const factory Failure.unauthorized({
    @Default('Session expired. Please sign in again.') String message,
  }) = UnauthorizedFailure;

  /// A catch-all for unexpected errors.
  const factory Failure.unknown({
    required Object error,
    StackTrace? stackTrace,
  }) = UnknownFailure;
}

/// Extracts a user-facing message from any [Failure] subtype.
///
/// Note: we use a plain extension method (not a getter on the sealed class)
/// because freezed v3 subclasses don't share a common [message] field.
extension FailureMessage on Failure {
  String get userMessage => switch (this) {
        ServerFailure(:final message) => message,
        NetworkFailure(:final message) => message,
        CacheFailure(:final message) => message,
        UnauthorizedFailure(:final message) => message,
        UnknownFailure() => 'An unexpected error occurred.',
      };
}
