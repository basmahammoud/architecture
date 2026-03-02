import 'dart:convert';

// دوال التحويل من وإلى JSON String
// ريسبونس ريست كود و ريسيت باسوورد
ForgetPasswordResponse forgetPasswordResponseFromJson(String str) =>
    ForgetPasswordResponse.fromJson(json.decode(str));

String forgetPasswordResponseToJson(ForgetPasswordResponse data) =>
    json.encode(data.toJson());

// الموديل الأساسي
class ForgetPasswordResponse {
  final String message;

  ForgetPasswordResponse({required this.message});

  factory ForgetPasswordResponse.fromJson(Map<String, dynamic> json) =>
      ForgetPasswordResponse(message: json["message"]);

  Map<String, dynamic> toJson() => {
        "message": message,
      };
}
