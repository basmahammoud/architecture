import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled20/presentation/blocs/authentication/forget_password_bloc/send_reset_code/send_reset_code_event.dart';
import 'package:untitled20/presentation/blocs/authentication/forget_password_bloc/send_reset_code/send_reset_code_state.dart';

import '../../../../../domain/repositories/authentication/send_reset_code_repository.dart';

class SendResetCodeBloc extends Bloc<SendResetCodeEvent, SendResetCodeState> {
  final SendResetCodeRepository repository;

  SendResetCodeBloc({required this.repository})
      : super(SendResetCodeInitial()) {
    on<SendResetCodeButtonPressed>((event, emit) async {
      emit(SendResetCodeLoading());
      try {
        final response = await repository.sendResetCode(event.params);
        emit(SendResetCodeSuccess(message: response.message));
      } catch (e) {
        emit(SendResetCodeFailure(error: e.toString()));
      }
    });
  }
}
