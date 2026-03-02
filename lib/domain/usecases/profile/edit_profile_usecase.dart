import 'package:untitled20/data/models/profile/edit_profile_params.dart';
import 'package:untitled20/domain/entities/profile/edit_profile_entity.dart';
import 'package:untitled20/domain/repositories/profile/edit_profile_repository.dart';

import '../../../core/network/usecase.dart';

class EditProfileUseCase
    implements UseCase<EditProfileEntity, EditProfileParams> {
  final EditProfileRepository editProfileRepository;

  EditProfileUseCase({required this.editProfileRepository});

  @override
  Future<EditProfileEntity> call(EditProfileParams params) async {
    return await editProfileRepository.editProfile(params);
  }
}
