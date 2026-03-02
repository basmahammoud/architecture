import '../../entities/profile/user_profile_entity.dart';

abstract class UserProfileRepository {
  Future<UserProfileEntity> getMyProfile();
}
