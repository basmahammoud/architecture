import '../../../data/models/authenticatin/forget_password_response.dart';
import '../../../data/models/authenticatin/reset_password_params.dart';

abstract class ResetPasswordRepository {
  Future<ForgetPasswordResponse> resetPassword(ResetPasswordParams params);
}
