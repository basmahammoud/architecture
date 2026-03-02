import 'package:untitled20/domain/repositories/authentication/reset_password_repository.dart';

import '../../data_source/authentication/reset_password_remote_source.dart';
import '../../models/authenticatin/forget_password_response.dart';
import '../../models/authenticatin/reset_password_params.dart';

class ResetPasswordRepositoryImpl implements ResetPasswordRepository {
  final ResetPasswordRemoteSource resetPasswordRemoteSource;

  ResetPasswordRepositoryImpl({required this.resetPasswordRemoteSource});

  @override
  Future<ForgetPasswordResponse> resetPassword(
      ResetPasswordParams params) async {
    return await resetPasswordRemoteSource.resetPassword(params);
  }
}
