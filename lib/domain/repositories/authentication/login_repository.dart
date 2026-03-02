import '../../../data/models/authenticatin/auth_login_params.dart';
import '../../entities/authentication/login_entity.dart';

abstract class LoginRepository {
  Future<LoginEntity> login(LoginParams params); // تسجيل الدخول
}
