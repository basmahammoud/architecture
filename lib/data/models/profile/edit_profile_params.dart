import 'dart:convert';

EditProfileParams editParamsFromJson(String str) =>
    EditProfileParams.fromJson(json.decode(str));

String editProfileParams(EditProfileParams data) => json.encode(data.toJson());

class EditProfileParams {
  final String name;
  final String phone;
  final String email;
  final String experience;
  final int seeking;
  final String? figma;
  final String? profilePicture;
  final String? coverPhoto;

  EditProfileParams({
    required this.name,
    required this.phone,
    required this.email,
    required this.experience,
    required this.seeking,
    this.figma,
    this.profilePicture,
    this.coverPhoto,
  });
  factory EditProfileParams.fromJson(Map<String, dynamic> json) =>
      EditProfileParams(
        name: json["name"],
        phone: json["phone"],
        email: json["email"],
        experience: json["experience"],
        seeking: json["seeking"],
        figma: json["figma"],
        profilePicture: json["profile_picture"],
        coverPhoto: json["cover_photo"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "phone": phone,
        "email": email,
        "experience": experience,
        "seeking": seeking,
        "figma": figma,
        "profile_picture": profilePicture,
        "cover_photo": coverPhoto,
      };
}
