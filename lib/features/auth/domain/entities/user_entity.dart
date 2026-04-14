import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_entity.freezed.dart';

/// The canonical representation of a signed-in user in the domain layer.
///
/// Pure Dart entity — no Flutter, no Dio, no JSON annotations.
/// [freezed] provides immutability, value equality, copyWith, and toString.
@freezed
abstract class UserEntity with _$UserEntity {
  const factory UserEntity({
    required String id,
    required String phone,
    String? name,
    String? email,
    String? avatarUrl,
    @Default(false) bool isVerified,
  }) = _UserEntity;
}
