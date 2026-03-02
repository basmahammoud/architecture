import '../../../data/models/authenticatin/forget_password_params.dart';
import '../../../data/models/authenticatin/forget_password_response.dart';

abstract class SendResetCodeRepository {
  Future<ForgetPasswordResponse> sendResetCode(ForgetPasswordParams params);
}
