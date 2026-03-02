import '../../../data/models/authenticatin/auth_register_params.dart';
import '../../entities/authentication/register_entity.dart';

abstract class RegisterRepository {
  Future<RegisterEntity> register(RegisterParams params); // تسجيل حساب جديد
}
