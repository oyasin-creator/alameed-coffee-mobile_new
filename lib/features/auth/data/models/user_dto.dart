import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:alameed_coffee_mobile_new/features/auth/domain/entities/user_entity.dart';

part 'user_dto.freezed.dart';
part 'user_dto.g.dart';

/// Data Transfer Object — raw shape returned by the API.
///
/// In freezed v3, JSON field renaming via [@JsonKey] inside the factory
/// constructor is flagged as invalid_annotation_target by the analyzer.
/// The correct approach is to use the [@JsonKey] annotation on the *class*
/// level by applying [fieldRename] via the build.yaml, or by overriding
/// field names on the generated private class — which freezed handles
/// automatically when you specify [@JsonKey] only at the field level in
/// the generated code.
///
/// For fields where the API name differs from the Dart name, we inform
/// json_serializable via [build.yaml] field_rename: snake (global), which
/// converts camelCase → snake_case automatically. Fields already matching
/// snake_case don't need explicit [@JsonKey].
@freezed
abstract class UserDto with _$UserDto {
  const UserDto._(); // enables toDomain()

  const factory UserDto({
    required String id,
    required String phone,
    String? name,
    String? email,
    // avatarUrl → avatar_url is handled by field_rename: snake in build.yaml
    String? avatarUrl,
    // isVerified → is_verified is handled by field_rename: snake in build.yaml
    @Default(false) bool isVerified,
  }) = _UserDto;

  factory UserDto.fromJson(Map<String, dynamic> json) =>
      _$UserDtoFromJson(json);

  /// Maps this DTO to the domain [UserEntity].
  UserEntity toDomain() => UserEntity(
        id: id,
        phone: phone,
        name: name,
        email: email,
        avatarUrl: avatarUrl,
        isVerified: isVerified,
      );
}

/// Full authentication response (tokens + user profile).
@freezed
abstract class AuthResponseDto with _$AuthResponseDto {
  const factory AuthResponseDto({
    // accessToken → access_token via field_rename: snake
    required String accessToken,
    // refreshToken → refresh_token via field_rename: snake
    required String refreshToken,
    required UserDto user,
  }) = _AuthResponseDto;

  factory AuthResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseDtoFromJson(json);
}
