import '../../../domain/entities/profile/user_profile_entity.dart';
import '../../../domain/repositories/profile/user_profile_repository.dart';
import '../../data_source/profile/user_profile_remote_source.dart';

class UserProfileRepositoryImpl implements UserProfileRepository {
  final UserProfileRemoteSource remoteSource;

  UserProfileRepositoryImpl({
    required this.remoteSource,
  });

  @override
  Future<UserProfileEntity> getMyProfile() async {
    try {
      final response = await remoteSource.getMyProfile();
      if (response == null) {
        throw Exception("No profile data found");
      }
      return response; // لأن UserProfileResponse يرث من UserProfileEntity
    } catch (e) {
      print('Error during fetching profile: $e');
      throw Exception('Get profile failed: $e');
    }
  }
}
