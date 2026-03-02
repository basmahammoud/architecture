import 'package:flutter/cupertino.dart';

import '../../../core/network/usecase.dart';
import '../../../data/models/authenticatin/auth_login_params.dart';
import '../../entities/authentication/login_entity.dart';
import '../../repositories/authentication/login_repository.dart';

class LoginUseCase implements UseCase<LoginEntity, LoginParams> {
  final LoginRepository authRepository;

  LoginUseCase({required this.authRepository});

  @override
  Future<LoginEntity> call(LoginParams params) async {
    debugPrint('📤 Calling Login UseCase');
    final result = await authRepository.login(params);
    debugPrint('📥 Login result: ${result.accessToken}');
    return result;
  }
}
