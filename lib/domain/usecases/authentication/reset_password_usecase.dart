import '../../../data/models/authenticatin/forget_password_response.dart';
import '../../../data/models/authenticatin/reset_password_params.dart';
import '../../repositories/authentication/reset_password_repository.dart';

class ResetPasswordUseCase {
  final ResetPasswordRepository repository;

  ResetPasswordUseCase(this.repository);

  Future<ForgetPasswordResponse> call(ResetPasswordParams params) {
    return repository.resetPassword(params);
  }
}
