import 'package:untitled20/domain/repositories/authentication/register_repository.dart';

import '../../../domain/entities/authentication/register_entity.dart';
import '../../data_source/authentication/register_remote_source.dart';
import '../../models/authenticatin/auth_register_params.dart';

class RegisterRepositoryImpl implements RegisterRepository {
  final RegisterRemoteSource registerRemoteSource;

  RegisterRepositoryImpl({required this.registerRemoteSource});

  @override
  Future<RegisterEntity> register(RegisterParams params) async {
    try {
      // استدعاء RegisterRemoteSource لتنفيذ طلب التسجيل
      final result = await registerRemoteSource.register(params);

      return result; // إرجاع النتيجة إذا كانت ناجحة
    } catch (e) {
      print('Error during registration: $e'); // طباعة الخطأ في الـ Console
      throw Exception('Register failed: $e'); // رمي استثناء مع الرسالة
    }
  }
}
