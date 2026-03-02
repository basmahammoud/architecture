import '../../../data/models/authenticatin/verify_email_params.dart';
import '../../../data/models/authenticatin/verify_email_response.dart';
import '../../../domain/repositories/authentication/verify_email_repository.dart';

class VerifyEmailUseCase {
  final VerifyEmailRepository verifyemailRepository;

  VerifyEmailUseCase(this.verifyemailRepository);

  Future<VerifyEmailResponse> call(VerifyEmailParams params) {
    return verifyemailRepository.verifyEmail(params);
  }
}
