class User {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String experience;
  final String? figma;
  final int visits;
  final int contacts;
  final bool isActive;
  final bool isBanned;
  final String? profilePicture;
  final String? coverPhoto;
  final DateTime createdAt;
  final DateTime updatedAt;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.experience,
    this.figma,
    required this.visits,
    required this.contacts,
    required this.isActive,
    required this.isBanned,
    this.profilePicture,
    this.coverPhoto,
    required this.createdAt,
    required this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        phone: json["phone"]?.toString() ?? '',
        experience: json["experience"] ?? '',
        figma: json["figma"],
        visits: json["visits"] ?? 0,
        contacts: json["contacts"] ?? 0,
        isActive: json["is_active"] == true,
        isBanned: json["is_banned"] == true,
        profilePicture: json["profile_picture"],
        coverPhoto: json["cover_photo"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "phone": phone,
        "experience": experience,
        "figma": figma,
        "visits": visits,
        "contacts": contacts,
        "is_active": isActive,
        "is_banned": isBanned,
        "profile_picture": profilePicture,
        "cover_photo": coverPhoto,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}
