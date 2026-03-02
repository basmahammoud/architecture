import 'package:untitled20/domain/repositories/authentication/send_reset_code_repository.dart';

import '../../../data/models/authenticatin/forget_password_params.dart';
import '../../../data/models/authenticatin/forget_password_response.dart';

class SendResetCodeUseCase {
  final SendResetCodeRepository repository;

  SendResetCodeUseCase(this.repository);

  Future<ForgetPasswordResponse> call(ForgetPasswordParams params) {
    return repository.sendResetCode(params);
  }
}
