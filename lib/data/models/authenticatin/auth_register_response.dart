import 'dart:convert';

import '../../../domain/entities/authentication/register_entity.dart';
import '../../../domain/entities/authentication/user.dart';

RegisterResponse registerResponseFromJson(String str) =>
    RegisterResponse.fromJson(json.decode(str));

String registerResponseToJson(RegisterResponse data) =>
    json.encode(data.toJson());

class RegisterResponse extends RegisterEntity {
  const RegisterResponse({
    required super.message,
    required super.accessToken,
    required super.tokenType,
    required super.user,
  });

  factory RegisterResponse.fromJson(Map<String, dynamic> json) =>
      RegisterResponse(
        message: json["message"] ?? "تم التسجيل بنجاح",
        accessToken: json["token"],
        tokenType: json["token_type"] ?? "",
        user: User.fromJson(json["user"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "access_token": accessToken,
        "token_type": tokenType,
        "user": user.toJson(),
      };
}
