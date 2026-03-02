import 'package:flutter/cupertino.dart';

import '../../../core/constants/constants.dart';
import '../../../core/network/call_api_service.dart';
import '../../models/authenticatin/auth_login_params.dart';
import '../../models/authenticatin/auth_login_response.dart';

abstract class LoginRemoteSource {
  // واجهة تحديد طريقة تسجيل الدخول
  Future<LoginResponse> login(LoginParams params);
}

class LoginRemoteSourceImpl implements LoginRemoteSource {
  final CallApiService callApiService;

  LoginRemoteSourceImpl({required this.callApiService});

  @override
  Future<LoginResponse> login(LoginParams params) async {
    try {
      // هنا تطبع القيم
      debugPrint('📤 Sending Login Data: ${params.toJson()}');

      // استدعاء API لتسجيل الدخول
      final response = await callApiService.apiRequest<LoginResponse>(
        url: Constants.loginUrl,
        method: Constants.POST,
        fromJson: (json) => LoginResponse.fromJson(json),
        params: params.toJson(),
      );
      Constants.authToken = response.accessToken;
      debugPrint('📥 Stored Auth Token: ${Constants.authToken}');
      debugPrint('📥 Received response: ${response.toJson()}');
      return response;
    } catch (e) {
      debugPrint('❌ Login failed: $e');
      throw Exception('Login failed: $e'); // التعامل مع الأخطاء
    }
  }
}
