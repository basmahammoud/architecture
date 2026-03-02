import 'dart:convert';

VerifyEmailResponse verifyEmailResponseFromJson(String str) =>
    VerifyEmailResponse.fromJson(json.decode(str));

String verifyEmailResponseToJson(VerifyEmailResponse data) =>
    json.encode(data.toJson());

class VerifyEmailResponse {
  final bool? success;
  final String message;

  VerifyEmailResponse({
    this.success,
    required this.message,
  });

  factory VerifyEmailResponse.fromJson(Map<String, dynamic> json) =>
      VerifyEmailResponse(
        success: json["success"] as bool?,
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
      };
}
