import 'package:equatable/equatable.dart';

import 'user_profile_entity.dart';

class EditProfileEntity extends Equatable {
  final String message;
  final UserProfileEntity user;

  const EditProfileEntity({
    required this.message,
    required this.user,
  });

  @override
  List<Object?> get props => [message, user];

  factory EditProfileEntity.fromJson(Map<String, dynamic> json) {
    return EditProfileEntity(
      message: json['message'] ?? '',
      user: UserProfileEntity.fromJson(json['user']),
    );
  }
}
