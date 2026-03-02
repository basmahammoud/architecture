import 'dart:convert';

VerifyEmailParams verifyEmailParamsFromJson(String str) =>
    VerifyEmailParams.fromJson(json.decode(str));

String verifyEmailParamsToJson(VerifyEmailParams data) =>
    json.encode(data.toJson());

class VerifyEmailParams {
  final String email;
  final String code;

  VerifyEmailParams({
    required this.email,
    required this.code,
  });

  factory VerifyEmailParams.fromJson(Map<String, dynamic> json) {
    // تحقق من أن القيم ليست null
    if (json["email"] == null || json["code"] == null) {
      throw Exception("Invalid JSON data");
    }
    return VerifyEmailParams(
      email: json["email"],
      code: json["code"],
    );
  }
  Map<String, dynamic> toJson() => {
        "email": email,
        "code": code,
      };
}
