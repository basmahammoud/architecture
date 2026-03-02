import 'package:untitled20/data/models/courses/subcategory_response.dart';

import '../../../core/constants/constants.dart';
import '../../../core/network/call_api_service.dart';

abstract class SubCategoryRemoteSource {
  Future<List<SubCategoryResponse>> getSubCategories(int categoryId);
}

class SubCategoryRemoteSourceImpl implements SubCategoryRemoteSource {
  final CallApiService apiService;

  SubCategoryRemoteSourceImpl({required this.apiService});

  @override
  Future<List<SubCategoryResponse>> getSubCategories(int categoryId) async {
    final response = await apiService.apiRequest(
      url: Constants.subCategoriesUrl(categoryId),
      method: Constants.GET,
      fromJson: (data) =>
          (data as List).map((e) => SubCategoryResponse.fromJson(e)).toList(),
    );

    return response;
  }
}
