import 'package:equatable/equatable.dart';

import '../../../../domain/entities/courses/subcategory_entity.dart';

abstract class SubCategoryState extends Equatable {
  const SubCategoryState();

  @override
  List<Object?> get props => [];
}

class SubCategoryInitial extends SubCategoryState {}

class SubCategoryLoading extends SubCategoryState {}

class SubCategoryLoaded extends SubCategoryState {
  final List<SubCategoryEntity> subCategories;

  const SubCategoryLoaded({required this.subCategories});

  @override
  List<Object?> get props => [subCategories];
}

class SubCategoryError extends SubCategoryState {
  final String message;

  const SubCategoryError({required this.message});

  @override
  List<Object?> get props => [message];
}
