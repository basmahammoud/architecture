import 'package:equatable/equatable.dart';

abstract class SubCategoryEvent extends Equatable {
  const SubCategoryEvent();

  @override
  List<Object?> get props => [];
}

class GetSubCategoriesEvent extends SubCategoryEvent {
  final int categoryId;

  const GetSubCategoriesEvent({required this.categoryId});

  @override
  List<Object?> get props => [categoryId];
}
