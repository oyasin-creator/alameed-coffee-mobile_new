import 'package:alameed_coffee_mobile_new/core/error/either_typedefs.dart';
import 'package:alameed_coffee_mobile_new/features/auth/domain/entities/user_entity.dart';
import 'package:alameed_coffee_mobile_new/features/auth/domain/repositories/auth_repository.dart';

/// Use-case: Request an OTP for a given phone number.
final class RequestOtpUseCase {
  const RequestOtpUseCase(this._repository);
  final AuthRepository _repository;
  Future<EitherVoid> call(String phoneNumber) =>
      _repository.requestOtp(phoneNumber);
}

/// Use-case: Verify the OTP code received on [phoneNumber].
///
/// On success, the repository persists the auth tokens internally,
/// and returns the [UserEntity] to the caller.
final class VerifyOtpUseCase {
  const VerifyOtpUseCase(this._repository);
  final AuthRepository _repository;
  Future<EitherResult<UserEntity>> call({
    required String phoneNumber,
    required String otp,
  }) =>
      _repository.verifyOtp(phoneNumber: phoneNumber, otp: otp);
}

/// Use-case: Sign the current user out and clear all local state.
final class SignOutUseCase {
  const SignOutUseCase(this._repository);
  final AuthRepository _repository;
  Future<EitherVoid> call() => _repository.signOut();
}
