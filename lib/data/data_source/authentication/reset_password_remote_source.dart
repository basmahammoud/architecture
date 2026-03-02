import '../../../core/constants/constants.dart';
import '../../../core/network/call_api_service.dart';
import '../../models/authenticatin/forget_password_response.dart';
import '../../models/authenticatin/reset_password_params.dart';

abstract class ResetPasswordRemoteSource {
  Future<ForgetPasswordResponse> resetPassword(ResetPasswordParams params);
}

class ResetPasswordRemoteSourceImpl implements ResetPasswordRemoteSource {
  final CallApiService apiService;

  ResetPasswordRemoteSourceImpl({required this.apiService});

  @override
  Future<ForgetPasswordResponse> resetPassword(
      ResetPasswordParams params) async {
    return await apiService.apiRequest<ForgetPasswordResponse>(
      url: Constants.resetpasswordUrl,
      method: Constants.POST,
      params: params.toJson(),
      fromJson: (json) => ForgetPasswordResponse.fromJson(json),
    );
  }
}
