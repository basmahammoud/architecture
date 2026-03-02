import 'package:equatable/equatable.dart';

import 'user.dart'; // استيراد الـ User

class LoginEntity extends Equatable {
  final String accessToken;
  final String tokenType;
  final User user;

  const LoginEntity({
    required this.accessToken,
    required this.tokenType,
    required this.user,
  });

  @override
  List<Object> get props => [accessToken, tokenType, user];

  factory LoginEntity.fromJson(Map<String, dynamic> json) {
    return LoginEntity(
      accessToken: json['access_token'] ?? '',
      tokenType: json['token_type'] ?? '',
      user: User.fromJson(json['user']),
    );
  }
}
