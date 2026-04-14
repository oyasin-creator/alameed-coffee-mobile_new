import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'package:alameed_coffee_mobile_new/features/auth/data/models/user_dto.dart';

part 'auth_remote_datasource.g.dart';

/// The raw network contract for the auth endpoints.
///
/// Using [retrofit] (code-generated Dio adapter) gives us:
///   - Compile-time safety on endpoint paths and parameter types.
///   - Automatic serialisation/deserialisation via json_serializable.
///   - No boilerplate Dio code scattered across the app — just annotated methods.
///
/// The generated implementation [_AuthRemoteDataSource] is automatically
/// produced by `build_runner` from the `part` directive above.
@RestApi()
abstract class AuthRemoteDataSource {
  factory AuthRemoteDataSource(Dio dio, {String baseUrl}) =
      _AuthRemoteDataSource;

  /// POST /auth/request-otp
  @POST('/auth/request-otp')
  Future<void> requestOtp(
    @Body() Map<String, dynamic> body,
  );

  /// POST /auth/verify-otp
  @POST('/auth/verify-otp')
  Future<AuthResponseDto> verifyOtp(
    @Body() Map<String, dynamic> body,
  );

  /// GET /auth/me — returns the current user profile.
  @GET('/auth/me')
  Future<UserDto> getMe();
}
