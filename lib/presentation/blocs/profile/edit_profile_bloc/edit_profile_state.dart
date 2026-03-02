import 'package:equatable/equatable.dart';
import 'package:untitled20/domain/entities/profile/edit_profile_entity.dart';

abstract class EditProfileState extends Equatable {
  const EditProfileState();

  @override
  List<Object?> get props => [];
}

class EditProfileInitial extends EditProfileState {}

class EditProfileLoading extends EditProfileState {}

class EditProfileSuccess extends EditProfileState {
  final EditProfileEntity editProfileEntity;

  const EditProfileSuccess({required this.editProfileEntity});

  @override
  List<Object?> get props => [editProfileEntity];
}

class EditProfileFailure extends EditProfileState {
  final String error;

  const EditProfileFailure({required this.error});

  @override
  List<Object?> get props => [error];
}
