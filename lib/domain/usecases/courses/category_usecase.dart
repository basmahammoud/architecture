import '../../../core/network/usecase.dart';
import '../../entities/courses/category_entity.dart';
import '../../repositories/courses/category_repository.dart';

class GetCategoriesUseCase implements UseCase<List<CategoryEntity>, NoParams> {
  final CategoryRepository categoryRepository;

  GetCategoriesUseCase({required this.categoryRepository});

  @override
  Future<List<CategoryEntity>> call(NoParams params) async {
    return await categoryRepository.getCategories();
  }
}
