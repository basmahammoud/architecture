import '../../../data/models/profile/edit_profile_params.dart';
import '../../entities/profile/edit_profile_entity.dart';

abstract class EditProfileRepository {
  Future<EditProfileEntity> editProfile(EditProfileParams params);
}
