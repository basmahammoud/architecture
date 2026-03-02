import '../../../core/network/usecase.dart';
import '../../entities/profile/user_profile_entity.dart';
import '../../repositories/profile/user_profile_repository.dart';

class UserProfileUseCase implements UseCase<UserProfileEntity, NoParams> {
  final UserProfileRepository userProfileRepository;

  UserProfileUseCase({
    required this.userProfileRepository,
  });
  @override
  Future<UserProfileEntity> call(NoParams params) {
    return userProfileRepository.getMyProfile();
  }
}
