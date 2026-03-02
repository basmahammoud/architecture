import 'package:equatable/equatable.dart';
import 'package:untitled20/data/models/profile/edit_profile_params.dart';

abstract class EditProfileEvent extends Equatable {
  const EditProfileEvent();

  @override
  List<Object> get props => [];
}

class EditProfileButtonPressed extends EditProfileEvent {
  final EditProfileParams params;

  const EditProfileButtonPressed({required this.params});

  @override
  List<Object> get props => [params];
}
