import 'package:untitled20/core/constants/constants.dart';
import 'package:untitled20/data/models/profile/edit_profile_params.dart';
import 'package:untitled20/data/models/profile/edit_profile_response.dart';

import '../../../core/network/call_api_service.dart';
import '../../../domain/entities/profile/edit_profile_entity.dart';

abstract class EditProfileRemoteSource {
  Future<EditProfileEntity> editProfile(EditProfileParams params);
}

class EditProfileRemoteSourceImpl implements EditProfileRemoteSource {
  final CallApiService apiService;

  EditProfileRemoteSourceImpl({required this.apiService});

  @override
  Future<EditProfileEntity> editProfile(EditProfileParams params) async {
    final response = await apiService.apiRequest<EditProfileResponse>(
      url: Constants.editprofileUrl,
      method: Constants.POST,
      params: params.toJson(),
      bearerToken: Constants.authToken,
      fromJson: (json) => EditProfileResponse.fromJson(json),
    );
    return response;
  }
}
