import 'package:equatable/equatable.dart';

import 'user.dart'; // استيراد الـ User

class RegisterEntity extends Equatable {
  final String message;
  final User user;
  final String accessToken;
  final String tokenType;

  const RegisterEntity({
    required this.message,
    required this.user,
    required this.accessToken,
    required this.tokenType,
  });

  @override
  List<Object> get props => [message, user, accessToken, tokenType];

  factory RegisterEntity.fromJson(Map<String, dynamic> json) {
    return RegisterEntity(
      message: json['message'] ?? '',
      user: User.fromJson(json['user']),
      accessToken: json['token'] ?? '',
      tokenType: json['token_type'] ?? '',
    );
  }
}
