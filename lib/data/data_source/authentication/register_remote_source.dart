import '../../../core/constants/constants.dart';
import '../../../core/network/call_api_service.dart';
import '../../models/authenticatin/auth_register_params.dart';
import '../../models/authenticatin/auth_register_response.dart';

abstract class RegisterRemoteSource {
  // واجهة تحديد طريقة التسجيل
  Future<RegisterResponse> register(RegisterParams params);
}

class RegisterRemoteSourceImpl implements RegisterRemoteSource {
  final CallApiService callApiService;

  RegisterRemoteSourceImpl({required this.callApiService});

  @override
  Future<RegisterResponse> register(RegisterParams params) async {
    try {
      // استدعاء API للتسجيل
      return await callApiService.apiRequest<RegisterResponse>(
        url: Constants.registerUrl,
        method: Constants.POST,
        fromJson: (json) => RegisterResponse.fromJson(json),
        params: params.toJson(),
      );

      //حفظ التوكين بعد التسجيل
      //token = Constants.authToken(registerEntity.accessToken);
    } catch (e) {
      throw Exception('Register failed: $e'); // التعامل مع الأخطاء
    }
  }
}
