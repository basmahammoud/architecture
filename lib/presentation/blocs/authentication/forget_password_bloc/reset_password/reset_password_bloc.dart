import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../data/models/authenticatin/reset_password_params.dart';
import '../../../../../domain/repositories/authentication/reset_password_repository.dart';
import 'reset_password_event.dart';
import 'reset_password_state.dart';

class ResetPasswordBloc extends Bloc<ResetPasswordEvent, ResetPasswordState> {
  final ResetPasswordRepository repository;

  ResetPasswordBloc({required this.repository})
      : super(ResetPasswordInitial()) {
    on<ResetPasswordButtonPressed>((event, emit) async {
      emit(ResetPasswordLoading());
      try {
        final response = await repository.resetPassword(ResetPasswordParams(
          email: event.email,
          newPassword: event.newPassword,
          code: event.code,
          passwordConfirmation: event.confirmNewPassword,
        ));
        emit(ResetPasswordSuccess(message: response.message));
      } catch (e) {
        emit(ResetPasswordFailure(error: e.toString()));
      }
    });
  }
}
