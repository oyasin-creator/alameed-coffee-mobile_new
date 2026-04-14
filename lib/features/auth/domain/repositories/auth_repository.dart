import 'package:alameed_coffee_mobile_new/core/error/either_typedefs.dart';
import 'package:alameed_coffee_mobile_new/features/auth/domain/entities/user_entity.dart';

/// Contract (port) for all authentication operations.
///
/// The domain layer defines the interface; the data layer provides the
/// concrete implementation. This inversion is the heart of Clean Architecture:
///
///   Domain  → knows  AuthRepository (abstract)  ← [this file]
///   Data    → knows  AuthRepositoryImpl          ← implements the above
///   UI      → knows  AuthRepository only (via Riverpod DI)
///
/// Advantages:
///   - The presentation can be tested with a fake/mock repository without any
///     real network or storage.
///   - Swapping the backend (e.g., from REST to GraphQL) requires changing
///     only the data layer — the domain/presentation stay untouched.
abstract interface class AuthRepository {
  /// Sends an OTP to [phoneNumber].
  Future<EitherVoid> requestOtp(String phoneNumber);

  /// Verifies the [otp] and returns the authenticated [UserEntity].
  Future<EitherResult<UserEntity>> verifyOtp({
    required String phoneNumber,
    required String otp,
  });

  /// Returns the currently authenticated user, or null if not signed in.
  Future<EitherResult<UserEntity?>> getCurrentUser();

  /// Signs out and clears all stored tokens.
  Future<EitherVoid> signOut();
}
