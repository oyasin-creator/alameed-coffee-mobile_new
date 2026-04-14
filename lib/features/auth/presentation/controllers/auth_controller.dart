import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:alameed_coffee_mobile_new/core/error/failures.dart';
import 'package:alameed_coffee_mobile_new/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:alameed_coffee_mobile_new/features/auth/presentation/state/auth_state.dart';

part 'auth_controller.g.dart';

/// The AuthController is the mediator between the UI and the domain layer.
///
/// It uses the new [Notifier] API (@riverpod annotation → Notifier subclass).
/// Why NOT [StateNotifier]?
///   - StateNotifier is legacy and requires manual state.copyWith chains.
///   - [Notifier] from riverpod_generator 2.x is the official replacement.
///   - [build()] replaces the constructor — it runs inside the Riverpod
///     container, so [ref] is available for reading other providers.
///
/// The controller:
///   1. Reads use-cases from the Riverpod container (not constructed directly).
///   2. Transitions between [AuthState] variants.
///   3. Never imports widgets or BuildContext.
@riverpod
class AuthController extends _$AuthController {
  @override
  AuthState build() => const AuthState.initial();

  /// Initiates an OTP request for the given [phoneNumber].
  Future<void> requestOtp(String phoneNumber) async {
    state = const AuthState.loading();

    final useCase = ref.read(requestOtpUseCaseProvider);
    final result = await useCase(phoneNumber.trim());

    result.fold(
      (failure) => state = AuthState.error(message: failure.userMessage),
      (_) => state = AuthState.otpSent(phoneNumber: phoneNumber.trim()),
    );
  }

  /// Verifies the [otp] entered by the user.
  Future<void> verifyOtp({
    required String phoneNumber,
    required String otp,
  }) async {
    state = const AuthState.loading();

    final useCase = ref.read(verifyOtpUseCaseProvider);
    final result = await useCase(phoneNumber: phoneNumber, otp: otp.trim());

    result.fold(
      (failure) => state = AuthState.error(message: failure.userMessage),
      (user) => state = AuthState.authenticated(user: user),
    );
  }

  /// Signs the user out and resets state.
  Future<void> signOut() async {
    final useCase = ref.read(signOutUseCaseProvider);
    await useCase();
    state = const AuthState.initial();
  }
}
