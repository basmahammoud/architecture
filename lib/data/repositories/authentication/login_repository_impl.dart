import 'package:flutter/foundation.dart';

import '../../../domain/entities/authentication/login_entity.dart';
import '../../../domain/repositories/authentication/login_repository.dart';
import '../../data_source/authentication/login_remote_source.dart';
import '../../models/authenticatin/auth_login_params.dart'; // عشان debugPrint

class LoginRepositoryImpl implements LoginRepository {
  final LoginRemoteSource loginRemoteSource;

  LoginRepositoryImpl({required this.loginRemoteSource});

  @override
  Future<LoginEntity> login(LoginParams params) async {
    try {
      // استدعاء LoginRemoteSource لتنفيذ طلب تسجيل الدخول
      debugPrint('📤 Calling remote source for login');
      final result = await loginRemoteSource.login(params);
      debugPrint('📥 Login successful: ${result.accessToken}');
      return result;
    } catch (e, stackTrace) {
      debugPrint('🔥 Login failed: $e');
      debugPrint('📌 StackTrace: $stackTrace');
      throw Exception('Login failed: $e'); // التعامل مع الخطأ
    }
  }
}
