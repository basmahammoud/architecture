import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled20/domain/usecases/profile/edit_profile_usecase.dart';

import 'edit_profile_event.dart';
import 'edit_profile_state.dart';

class EditProfileBloc extends Bloc<EditProfileEvent, EditProfileState> {
  final EditProfileUseCase editProfileUseCase;

  EditProfileBloc({required this.editProfileUseCase})
      : super(EditProfileInitial()) {
    on<EditProfileButtonPressed>(_onEditProfileButtonPressed);
  }

  Future<void> _onEditProfileButtonPressed(
    EditProfileButtonPressed event,
    Emitter<EditProfileState> emit,
  ) async {
    emit(EditProfileLoading());
    try {
      final result = await editProfileUseCase(event.params);
      emit(EditProfileSuccess(editProfileEntity: result));
    } catch (e) {
      emit(EditProfileFailure(error: e.toString()));
    }
  }
}
