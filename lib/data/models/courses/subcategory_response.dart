import 'dart:convert';

import '../../../domain/entities/courses/subcategory_entity.dart';

List<SubCategoryResponse> subCategoriesResponseFromJson(String str) =>
    List<SubCategoryResponse>.from(
        json.decode(str).map((x) => SubCategoryResponse.fromJson(x)));

String subCategoriesResponseToJson(List<SubCategoryResponse> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class SubCategoryResponse extends SubCategoryEntity {
  const SubCategoryResponse({
    required super.id,
    required super.categoryId,
    required super.type,
    required super.name,
    required super.isPaid,
    required super.createdAt,
    required super.updatedAt,
  });

  factory SubCategoryResponse.fromJson(Map<String, dynamic> json) =>
      SubCategoryResponse(
        id: json["id"],
        categoryId: json["category_id"],
        name: json["name"] ?? '',
        type: json["type"],
        isPaid: json["is_paid"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "category_id": categoryId,
        "name": name,
        "type": type,
        "is_paid": isPaid,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}
