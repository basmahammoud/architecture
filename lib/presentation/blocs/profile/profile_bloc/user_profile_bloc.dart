import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled20/presentation/blocs/profile/profile_bloc/user_profile_event.dart';
import 'package:untitled20/presentation/blocs/profile/profile_bloc/user_profile_state.dart';

import '../../../../core/network/usecase.dart';
import '../../../../domain/usecases/profile/user_profile_usecase.dart';

class UserProfileBloc extends Bloc<UserProfileEvent, UserProfileState> {
  final UserProfileUseCase useCase;

  UserProfileBloc({required this.useCase}) : super(UserProfileInitial()) {
    on<GetMyProfileEvent>((event, emit) async {
      emit(UserProfileLoading());
      try {
        final profile = await useCase.call(NoParams());
        emit(UserProfileLoaded(profile));
      } catch (e) {
        emit(UserProfileError(e.toString()));
      }
    });
  }
}
