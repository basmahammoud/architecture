import 'package:untitled20/core/constants/constants.dart';

import '../../../core/network/call_api_service.dart';
import '../../models/courses/category_response.dart';

abstract class CategoryRemoteSource {
  Future<List<CategoryResponse>> getCategories();
}

class CategoryRemoteSourceImpl implements CategoryRemoteSource {
  final CallApiService apiService;

  CategoryRemoteSourceImpl({required this.apiService});

  @override
  Future<List<CategoryResponse>> getCategories() async {
    return await apiService.apiRequest<List<CategoryResponse>>(
      url: Constants.categoriesUrl,
      method: Constants.GET,
      fromJson: (data) => List<CategoryResponse>.from(
        data.map((item) => CategoryResponse.fromJson(item)),
      ),
    );
  }
}
