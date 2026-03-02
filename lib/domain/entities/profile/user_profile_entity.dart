import 'package:equatable/equatable.dart';

class UserProfileEntity extends Equatable {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String? experience;
  final int seeking;
  final int visits;
  final int contacts;
  final bool isActive;
  final bool isBanned;
  final String? figma;
  final String? profilePicture;
  final String? coverPhoto;
  final DateTime createdAt;
  final DateTime updatedAt;

  const UserProfileEntity({
    required this.id,
    this.figma,
    required this.name,
    required this.email,
    required this.phone,
    this.experience,
    required this.seeking,
    required this.visits,
    required this.contacts,
    required this.isActive,
    required this.isBanned,
    this.profilePicture,
    this.coverPhoto,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        email,
        phone,
        experience,
        seeking,
        visits,
        contacts,
        isActive,
        isBanned,
        profilePicture,
        coverPhoto,
        createdAt,
        updatedAt,
      ];

  factory UserProfileEntity.fromJson(Map<String, dynamic> json) {
    return UserProfileEntity(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      experience: json['experience'],
      isActive: json['is_active'] == 1,
      isBanned: json['is_banned'] == 1,
      profilePicture: json['profile_picture'],
      coverPhoto: json['cover_photo'],
      seeking: json['Seeking'],
      visits: json['visits'],
      contacts: json['contacts'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }
}
