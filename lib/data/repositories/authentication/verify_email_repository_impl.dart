import '../../../domain/repositories/authentication/verify_email_repository.dart';
import '../../data_source/authentication/verify_email_remote_source.dart';
import '../../models/authenticatin/verify_email_params.dart';
import '../../models/authenticatin/verify_email_response.dart';

class VerifyEmailRepositoryImpl implements VerifyEmailRepository {
  final VerifyEmailRemoteSource verifyEmailRemoteSource;

  VerifyEmailRepositoryImpl({required this.verifyEmailRemoteSource});

  @override
  Future<VerifyEmailResponse> verifyEmail(VerifyEmailParams params) async {
    return await verifyEmailRemoteSource.verifyEmail(params);
  }
}
