import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:alameed_coffee_mobile_new/features/auth/domain/entities/user_entity.dart';

part 'auth_state.freezed.dart';

/// Dart 3 sealed class representing every possible state of the auth flow.
///
/// Using a freezed sealed class (rather than enum + booleans) gives us:
///   1. Pattern exhaustiveness — the compiler errors if a UI switch forgets a case.
///   2. Typed payloads per state — [AuthAuthenticated] carries a [UserEntity],
///      [AuthError] carries a message string.
///   3. Zero ambiguity — you can never be isLoading AND hasError at once.
///
/// Consumers pattern-match cleanly:
///   ```dart
///   switch (state) {
///     case AuthInitial()       => const _IdleView(),
///     case AuthLoading()       => const CircularProgressIndicator(),
///     case AuthOtpSent()       => OtpInputWidget(phone: state.phoneNumber),
///     case AuthAuthenticated() => HomeRedirectWidget(user: state.user),
///     case AuthError()         => ErrorBanner(message: state.message),
///   }
///   ```
@freezed
sealed class AuthState with _$AuthState {
  /// The user has not interacted yet (initial landing).
  const factory AuthState.initial() = AuthInitial;

  /// An async operation is in progress (OTP request or verification).
  const factory AuthState.loading() = AuthLoading;

  /// OTP successfully dispatched; waiting for user to enter it.
  const factory AuthState.otpSent({required String phoneNumber}) = AuthOtpSent;

  /// OTP verified; user is authenticated.
  const factory AuthState.authenticated({required UserEntity user}) =
      AuthAuthenticated;

  /// Something went wrong.
  const factory AuthState.error({required String message}) = AuthError;
}
