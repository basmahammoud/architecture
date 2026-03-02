import '../../entities/courses/subcategory_entity.dart';

abstract class SubCategoryRepository {
  Future<List<SubCategoryEntity>> getSubCategories(int categoryId);
}
