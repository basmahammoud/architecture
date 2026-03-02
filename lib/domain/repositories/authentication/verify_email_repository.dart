import '../../../data/models/authenticatin/verify_email_params.dart';
import '../../../data/models/authenticatin/verify_email_response.dart';

abstract class VerifyEmailRepository {
  Future<VerifyEmailResponse> verifyEmail(VerifyEmailParams params);
}
