import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/usecases/authentication/auth_register_usecase.dart';
import 'register_event.dart';
import 'register_state.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  final RegisterUseCase registerUseCase;

  RegisterBloc({required this.registerUseCase}) : super(RegisterInitial()) {
    on<RegisterButtonPressed>((event, emit) async {
      emit(RegisterLoading());
      try {
        final result = await registerUseCase.call(event.registerParams);
        emit(RegisterSuccess(registerEntity: result));
      } catch (e) {
        emit(RegisterFailure(message: e.toString()));
      }
    });
  }
}
