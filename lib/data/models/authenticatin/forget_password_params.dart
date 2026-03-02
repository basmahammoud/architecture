import 'dart:convert';

// دوال التحويل من وإلى JSON String
ForgetPasswordParams forgetPasswordParamsFromJson(String str) =>
    ForgetPasswordParams.fromJson(json.decode(str));

String forgetPasswordParamsToJson(ForgetPasswordParams data) =>
    json.encode(data.toJson());

// الموديل الأساسي
class ForgetPasswordParams {
  final String email;

  ForgetPasswordParams({required this.email});

  factory ForgetPasswordParams.fromJson(Map<String, dynamic> json) =>
      ForgetPasswordParams(
        email: json["email"],
      );

  Map<String, dynamic> toJson() => {
        "email": email,
      };
}
