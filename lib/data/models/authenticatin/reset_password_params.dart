import 'dart:convert';

// دوال التحويل من وإلى JSON String
ResetPasswordParams resetPasswordParamsFromJson(String str) =>
    ResetPasswordParams.fromJson(json.decode(str));

String resetPasswordParamsToJson(ResetPasswordParams data) =>
    json.encode(data.toJson());

// الموديل الأساسي
class ResetPasswordParams {
  final String email;
  final String newPassword;
  final String code;
  final String passwordConfirmation;
  ResetPasswordParams({
    required this.email,
    required this.newPassword,
    required this.code,
    required this.passwordConfirmation,
  });

  factory ResetPasswordParams.fromJson(Map<String, dynamic> json) =>
      ResetPasswordParams(
          email: json["email"],
          newPassword: json["password"],
          code: json["code"],
          passwordConfirmation: json["password_confirmation"]);

  Map<String, dynamic> toJson() => {
        "email": email,
        "password": newPassword,
        "code": code,
        'password_confirmation': passwordConfirmation,
      };
}
