import '../../../core/network/usecase.dart';
import '../../../data/models/authenticatin/auth_register_params.dart';
import '../../entities/authentication/register_entity.dart';
import '../../repositories/authentication/register_repository.dart';

class RegisterUseCase implements UseCase<RegisterEntity, RegisterParams> {
  final RegisterRepository authRepository;

  RegisterUseCase({required this.authRepository});

  @override
  Future<RegisterEntity> call(RegisterParams params) async {
    return await authRepository.register(params);
  }
}
