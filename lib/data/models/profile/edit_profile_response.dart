import 'dart:convert';

import '../../../domain/entities/profile/edit_profile_entity.dart';
import 'user_profile_response.dart';

EditProfileResponse editProfileResponseFromJson(String str) =>
    EditProfileResponse.fromJson(json.decode(str));

String editProfileResponseToJson(EditProfileResponse data) =>
    json.encode(data.toJson());

class EditProfileResponse extends EditProfileEntity {
  const EditProfileResponse({
    required super.message,
    required super.user,
  });

  factory EditProfileResponse.fromJson(Map<String, dynamic> json) =>
      EditProfileResponse(
        message: json["message"],
        user: UserProfileResponse.fromJson(json["user"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "user": (user as UserProfileResponse).toJson(),
      };
}
