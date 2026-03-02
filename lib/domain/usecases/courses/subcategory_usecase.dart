import '../../../core/network/usecase.dart';
import '../../entities/courses/subcategory_entity.dart';
import '../../repositories/courses/subcategory_repository.dart';

// UseCase يأخذ categoryId كـ int ويرجع List<SubCategoryEntity>
class GetSubCategoriesUseCase implements UseCase<List<SubCategoryEntity>, int> {
  final SubCategoryRepository subCategoryRepository;

  GetSubCategoriesUseCase({required this.subCategoryRepository});

  @override
  Future<List<SubCategoryEntity>> call(int categoryId) async {
    return await subCategoryRepository.getSubCategories(categoryId);
  }
}
