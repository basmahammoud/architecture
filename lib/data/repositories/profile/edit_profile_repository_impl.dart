import 'package:untitled20/data/models/profile/edit_profile_params.dart';
import 'package:untitled20/domain/entities/profile/edit_profile_entity.dart';

import '../../../domain/repositories/profile/edit_profile_repository.dart';
import '../../data_source/profile/edit_profile_remote_source.dart';

class EditProfileRepositoryImpl implements EditProfileRepository {
  final EditProfileRemoteSource remoteSource;

  EditProfileRepositoryImpl({required this.remoteSource});

  @override
  Future<EditProfileEntity> editProfile(EditProfileParams params) async {
    try {
      // استدعاء الـ Remote Source لتحديث البيانات
      final result = await remoteSource.editProfile(params);

      // إرجاع النتيجة التي تم الحصول عليها
      return result;
    } catch (e) {
      throw Exception('Error updating profile: $e');
    }
  }
}
