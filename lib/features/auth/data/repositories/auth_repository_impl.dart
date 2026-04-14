import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:alameed_coffee_mobile_new/core/error/either_typedefs.dart';
import 'package:alameed_coffee_mobile_new/core/error/failures.dart';
import 'package:alameed_coffee_mobile_new/core/network/dio_exception_mapper.dart';
import 'package:alameed_coffee_mobile_new/core/network/dio_provider.dart';
import 'package:alameed_coffee_mobile_new/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:alameed_coffee_mobile_new/features/auth/domain/entities/user_entity.dart';
import 'package:alameed_coffee_mobile_new/features/auth/domain/repositories/auth_repository.dart';
import 'package:alameed_coffee_mobile_new/features/auth/domain/usecases/auth_usecases.dart';

part 'auth_repository_impl.g.dart';

// ---------------------------------------------------------------------------
// Riverpod providers — DI bindings
//
// WHY provide the abstract type [AuthRepository] not the concrete impl?
//   - The presentation / domain layers only import [AuthRepository].
//   - In tests you override this provider with a fake:
//       overrides: [authRepositoryProvider.overrideWithValue(FakeAuthRepo())]
// ---------------------------------------------------------------------------
@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) => AuthRepositoryImpl(
      remoteDataSource: AuthRemoteDataSource(ref.read(dioProvider)),
      secureStorage: ref.read(secureStorageProvider),
    );

// ── Use-case providers ────────────────────────────────────────────────────
@riverpod
RequestOtpUseCase requestOtpUseCase(Ref ref) =>
    RequestOtpUseCase(ref.read(authRepositoryProvider));

@riverpod
VerifyOtpUseCase verifyOtpUseCase(Ref ref) =>
    VerifyOtpUseCase(ref.read(authRepositoryProvider));

@riverpod
SignOutUseCase signOutUseCase(Ref ref) =>
    SignOutUseCase(ref.read(authRepositoryProvider));

// ---------------------------------------------------------------------------
// Concrete repository implementation
// ---------------------------------------------------------------------------
final class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.secureStorage,
  });

  final AuthRemoteDataSource remoteDataSource;
  final FlutterSecureStorage secureStorage;

  static const _tokenKey = 'auth_access_token';
  static const _refreshKey = 'auth_refresh_token';

  @override
  Future<EitherVoid> requestOtp(String phoneNumber) async {
    try {
      await remoteDataSource.requestOtp({'phone': phoneNumber});
      return const Right(null);
    } on DioException catch (e) {
      return Left(DioExceptionMapper.toFailure(e));
    } catch (e, st) {
      return Left(Failure.unknown(error: e, stackTrace: st));
    }
  }

  @override
  Future<EitherResult<UserEntity>> verifyOtp({
    required String phoneNumber,
    required String otp,
  }) async {
    try {
      final response = await remoteDataSource.verifyOtp({
        'phone': phoneNumber,
        'otp': otp,
      });
      await Future.wait([
        secureStorage.write(key: _tokenKey, value: response.accessToken),
        secureStorage.write(key: _refreshKey, value: response.refreshToken),
      ]);
      return Right(response.user.toDomain());
    } on DioException catch (e) {
      return Left(DioExceptionMapper.toFailure(e));
    } catch (e, st) {
      return Left(Failure.unknown(error: e, stackTrace: st));
    }
  }

  @override
  Future<EitherResult<UserEntity?>> getCurrentUser() async {
    try {
      final token = await secureStorage.read(key: _tokenKey);
      if (token == null) return const Right(null);
      final userDto = await remoteDataSource.getMe();
      return Right(userDto.toDomain());
    } on DioException catch (e) {
      return Left(DioExceptionMapper.toFailure(e));
    } catch (e, st) {
      return Left(Failure.unknown(error: e, stackTrace: st));
    }
  }

  @override
  Future<EitherVoid> signOut() async {
    try {
      await Future.wait([
        secureStorage.delete(key: _tokenKey),
        secureStorage.delete(key: _refreshKey),
      ]);
      return const Right(null);
    } catch (e, st) {
      return Left(Failure.unknown(error: e, stackTrace: st));
    }
  }
}
