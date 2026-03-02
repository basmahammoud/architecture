import 'package:untitled20/core/constants/constants.dart';

import '../../../core/network/call_api_service.dart';
import '../../models/profile/user_profile_response.dart';

abstract class UserProfileRemoteSource {
  Future<UserProfileResponse> getMyProfile();
}

class UserProfileRemoteSourceImpl implements UserProfileRemoteSource {
  final CallApiService apiService;

  UserProfileRemoteSourceImpl({
    required this.apiService,
  });

  @override
  Future<UserProfileResponse> getMyProfile() async {
    return await apiService.apiRequest<UserProfileResponse>(
      url: Constants.userprofileUrl,
      method: 'GET',
      bearerToken: Constants.authToken,
      // fromJson: (json) {
      //   // متوقع الريسبونس يكون {"user": {...}}
      //   final userJson = json['user'];
      //   return UserProfileResponse.fromJson(userJson);
      // },
      fromJson: (json) => UserProfileResponse.fromJson(json['user']),
    );
  }
}
