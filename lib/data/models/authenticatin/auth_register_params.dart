import 'dart:convert';

RegisterParams registerParamsFromJson(String str) =>
    RegisterParams.fromJson(json.decode(str));

String registerParamsToJson(RegisterParams data) => json.encode(data.toJson());

class RegisterParams {
  final int? id;
  final String name;
  final String email;
  final String phone;
  final String experience;
  final String? figma;
  final int seeking;
  final int? visits;
  final int? contacts;
  final bool? isActive;
  final bool? isBanned;
  final DateTime? birthDate; //
  final String? profilePicture;
  final String? coverPhoto;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String password;
  final String passwordConfirmation;

  RegisterParams({
    this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.phone,
    required this.passwordConfirmation,
    required this.experience,
    this.figma,
    required this.seeking,
    this.visits,
    this.contacts,
    this.isActive,
    this.isBanned,
    this.birthDate, //
    this.profilePicture,
    this.coverPhoto,
    this.createdAt,
    this.updatedAt,
  });

  factory RegisterParams.fromJson(Map<String, dynamic> json) => RegisterParams(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        phone: json["phone"] ?? '',
        experience: json["experience"] ?? '',
        figma: json["figma"],
        seeking: json["seeking"],
        visits: json["visits"],
        contacts: json["contacts"],
        isActive: json["is_active"],
        isBanned: json["is_banned"],
        birthDate: json["birth_date"] != null
            ? DateTime.parse(json["birth_date"])
            : null, // ✅
        profilePicture: json["profile_picture"],
        coverPhoto: json["cover_photo"],
        createdAt: json["created_at"] != null
            ? DateTime.parse(json["created_at"])
            : null,
        updatedAt: json["updated_at"] != null
            ? DateTime.parse(json["updated_at"])
            : null,
        password: json["password"] ?? '',
        passwordConfirmation: json["password_confirmation"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "phone": phone.isEmpty ? '0' : phone,
        "experience": experience.isEmpty ? '0' : experience,
        "figma": figma,
        "seeking": seeking,
        "visits": visits,
        "contacts": contacts,
        "is_active": isActive,
        "is_banned": isBanned,
        "birth_date": birthDate?.toIso8601String(), // ✅
        "profile_picture": profilePicture,
        "cover_photo": coverPhoto,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "password": password,
        "password_confirmation": passwordConfirmation,
      };
}
