import '../../../domain/entities/courses/subcategory_entity.dart';
import '../../../domain/repositories/courses/subcategory_repository.dart';
import '../../data_source/courses/subcategory_remote_source.dart';

class SubCategoryRepositoryImpl implements SubCategoryRepository {
  final SubCategoryRemoteSource remoteSource;

  SubCategoryRepositoryImpl({required this.remoteSource});

  @override
  Future<List<SubCategoryEntity>> getSubCategories(int categoryId) async {
    final subCategories = await remoteSource.getSubCategories(categoryId);
    return subCategories;
  }
}
