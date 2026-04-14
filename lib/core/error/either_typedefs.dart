import 'package:fpdart/fpdart.dart';

import 'package:alameed_coffee_mobile_new/core/error/failures.dart';

/// Functional-style return type aliases used throughout all features.
///
/// Every repository method and use-case returns one of these so the UI
/// gets typed results — no `try/catch` in presentation code.
///
/// ```dart
/// // Success  → Right(value)
/// // Failure  → Left(Failure subtype)
/// final EitherResult<UserEntity> result = await repo.getUser('123');
/// result.fold(
///   (failure) => state = AuthState.error(failure.userMessage),
///   (user)    => state = AuthState.authenticated(user: user),
/// );
/// ```
typedef EitherResult<T> = Either<Failure, T>;

/// Convenience alias when the success type is [void].
typedef EitherVoid = Either<Failure, void>;
