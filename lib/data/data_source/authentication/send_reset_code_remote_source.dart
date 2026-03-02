import '../../../core/constants/constants.dart';
import '../../../core/network/call_api_service.dart';
import '../../models/authenticatin/forget_password_params.dart';
import '../../models/authenticatin/forget_password_response.dart';

abstract class SendResetCodeRemoteSource {
  Future<ForgetPasswordResponse> sendResetCode(ForgetPasswordParams params);
}

class SendResetCodeRemoteSourceImpl implements SendResetCodeRemoteSource {
  final CallApiService apiService;

  SendResetCodeRemoteSourceImpl({required this.apiService});

  @override
  Future<ForgetPasswordResponse> sendResetCode(
      ForgetPasswordParams params) async {
    return await apiService.apiRequest<ForgetPasswordResponse>(
      url: Constants.resetcodeUrl,
      method: Constants.POST,
      params: params.toJson(),
      fromJson: (json) => ForgetPasswordResponse.fromJson(json),
    );
  }
}
