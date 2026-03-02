import '../../../core/constants/constants.dart';
import '../../../core/network/call_api_service.dart';
import '../../models/authenticatin/verify_email_params.dart';
import '../../models/authenticatin/verify_email_response.dart';

abstract class VerifyEmailRemoteSource {
  Future<VerifyEmailResponse> verifyEmail(VerifyEmailParams params);
}

class VerifyEmailRemoteSourceImpl implements VerifyEmailRemoteSource {
  final CallApiService apiService;

  VerifyEmailRemoteSourceImpl({required this.apiService});

  @override
  Future<VerifyEmailResponse> verifyEmail(VerifyEmailParams params) async {
    return await apiService.apiRequest<VerifyEmailResponse>(
      url: Constants.verifyEmailUrl,
      method: Constants.POST,
      params: params.toJson(),
      fromJson: (json) => VerifyEmailResponse.fromJson(json),
      bearerToken: Constants.authToken,
    );
  }
}
