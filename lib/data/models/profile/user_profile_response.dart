import 'dart:convert';

import '../../../domain/entities/profile/user_profile_entity.dart';

UserProfileResponse userProfileResponseFromJson(String str) =>
    UserProfileResponse.fromJson(json.decode(str));

String userProfileResponseToJson(UserProfileResponse data) =>
    json.encode(data.toJson());

class UserProfileResponse extends UserProfileEntity {
  const UserProfileResponse({
    required super.id,
    required super.name,
    required super.email,
    required super.phone,
    super.experience,
    required super.seeking,
    required super.visits,
    required super.contacts,
    required super.isActive,
    required super.isBanned,
    super.figma,
    super.profilePicture,
    super.coverPhoto,
    required super.createdAt,
    required super.updatedAt,
  });

  factory UserProfileResponse.fromJson(Map<String, dynamic> json) {
    print(json); // ⬅️ عشان نعرف بالضبط القيم اللي جايه
    return UserProfileResponse(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone']?.toString() ?? '',
      experience: json['experience'],
      seeking: json['seeking'],
      isActive: int.tryParse(json['is_active']?.toString() ?? '0') == 1,
      isBanned: int.tryParse(json['is_banned']?.toString() ?? '0') == 1,
      visits: int.tryParse(json['visits']?.toString() ?? '0') ?? 0,
      contacts: int.tryParse(json['contacts']?.toString() ?? '0') ?? 0,
      figma: json['figma'],
      profilePicture: json['profile_picture'],
      coverPhoto: json['cover_photo'],
      createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updated_at'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'phone': phone,
        'experience': experience,
        'seeking': seeking,
        'visits': visits,
        'contacts': contacts,
        'is_active': isActive ? 1 : 0,
        'is_banned': isBanned ? 1 : 0,
        'figma': figma,
        'profile_picture': profilePicture,
        'cover_photo': coverPhoto,
        'created_at': createdAt.toIso8601String(),
        'updated_at': updatedAt.toIso8601String(),
      };
}
