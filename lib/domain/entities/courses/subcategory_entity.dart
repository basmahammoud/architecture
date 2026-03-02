import 'package:equatable/equatable.dart';

class SubCategoryEntity extends Equatable {
  final int id;
  final int categoryId;
  final String name;
  final int type;
  final int isPaid;
  final DateTime createdAt;
  final DateTime updatedAt;

  const SubCategoryEntity({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.type,
    required this.isPaid,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object> get props => [
        id,
        categoryId,
        name,
        type,
        isPaid,
        createdAt,
        updatedAt,
      ];

  factory SubCategoryEntity.fromJson(Map<String, dynamic> json) {
    return SubCategoryEntity(
      id: json['id'] as int,
      categoryId: json['category_id'] as int,
      name: json['name'] ?? '',
      type: json['type'] as int,
      isPaid: json['is_paid'] as int,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }
}
