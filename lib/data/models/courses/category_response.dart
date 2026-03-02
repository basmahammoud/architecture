import 'dart:convert';

import '../../../domain/entities/courses/category_entity.dart';

List<CategoryResponse> categoriesResponseFromJson(String str) =>
    List<CategoryResponse>.from(
        json.decode(str).map((x) => CategoryResponse.fromJson(x)));

String categoriesResponseToJson(List<CategoryResponse> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CategoryResponse extends CategoryEntity {
  const CategoryResponse({
    required super.id,
    required super.type,
    required super.name,
    required super.image,
    required super.createdAt,
    required super.updatedAt,
  });

  factory CategoryResponse.fromJson(Map<String, dynamic> json) =>
      CategoryResponse(
        id: json["id"],
        type: json["type"],
        name: json["name"] ?? '',
        image: json["image"] ?? '',
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "type": type,
        "name": name,
        "image": image,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}
