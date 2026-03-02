import '../../../domain/entities/courses/category_entity.dart';
import '../../../domain/repositories/courses/category_repository.dart';
import '../../data_source/courses/category_remote_source.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  final CategoryRemoteSource remoteSource;

  CategoryRepositoryImpl({required this.remoteSource});

  @override
  Future<List<CategoryEntity>> getCategories() async {
    final categories = await remoteSource.getCategories();
    return categories;
  }
}
