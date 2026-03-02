// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import '../../../../domain/usecases/authentication/verify_email_usecase.dart';
// import 'verify_email_event.dart';
// import 'verify_email_state.dart';
//
// class VerifyEmailBloc extends Bloc<VerifyEmailEvent, VerifyEmailState> {
//   final VerifyEmailUseCase useCase;
//
//   VerifyEmailBloc({required this.useCase}) : super(VerifyEmailInitial()) {
//     on<VerifyEmailRequested>(_onVerifyEmailRequested);
//   }
//
//   Future<void> _onVerifyEmailRequested(
//     VerifyEmailRequested event,
//     Emitter<VerifyEmailState> emit,
//   ) async {
//     emit(VerifyEmailLoading());
//     try {
//       final response = await useCase.call(event.params);
//       emit(VerifyEmailSuccess(response));
//     } catch (e) {
//       emit(VerifyEmailFailure(e.toString()));
//     }
//   }
// }
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled20/presentation/blocs/authentication/verify_email_bloc/verify_email_event.dart';
import 'package:untitled20/presentation/blocs/authentication/verify_email_bloc/verify_email_state.dart';

import '../../../../../domain/repositories/authentication/verify_email_repository.dart';

class VerifyEmailBloc extends Bloc<VerifyEmailEvent, VerifyEmailState> {
  final VerifyEmailRepository repository;

  VerifyEmailBloc({required this.repository}) : super(VerifyEmailInitial()) {
    on<VerifyEmailRequested>((event, emit) async {
      emit(VerifyEmailLoading());
      try {
        final response = await repository.verifyEmail(event.params);
        emit(VerifyEmailSuccess(response));
      } catch (e) {
        emit(VerifyEmailFailure(e.toString()));
      }
    });
  }
}
