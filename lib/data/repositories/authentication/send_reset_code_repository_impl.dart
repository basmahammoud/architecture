import '../../../domain/repositories/authentication/send_reset_code_repository.dart';
import '../../data_source/authentication/send_reset_code_remote_source.dart';
import '../../models/authenticatin/forget_password_params.dart';
import '../../models/authenticatin/forget_password_response.dart';

class SendResetCodeRepositoryImpl implements SendResetCodeRepository {
  final SendResetCodeRemoteSource sendResetCodeRemoteSource;

  SendResetCodeRepositoryImpl({required this.sendResetCodeRemoteSource});

  @override
  Future<ForgetPasswordResponse> sendResetCode(
      ForgetPasswordParams params) async {
    return await sendResetCodeRemoteSource.sendResetCode(params);
  }
}
