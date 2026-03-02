import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled20/core/constants/constants.dart';

import '../../../../domain/usecases/authentication/auth_login_usecase.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUseCase loginUseCase;

  LoginBloc({required this.loginUseCase}) : super(LoginInitial()) {
    on<LoginButtonPressed>((event, emit) async {
      emit(LoginLoading());
      debugPrint('📤 Login Button Pressed: ${event.loginParams.toJson()}');
      try {
        final result = await loginUseCase.call(event.loginParams);
        Constants.authToken = result.accessToken;
        debugPrint('📥 Login Success: ${result.accessToken}');
        emit(LoginSuccess(loginEntity: result));
      } catch (e) {
        debugPrint('❌ Login Failed: $e');
        emit(LoginFailure(message: e.toString()));
      }
    });
  }
}
