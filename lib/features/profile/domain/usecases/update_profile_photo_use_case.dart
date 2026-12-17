import 'package:academic_life/features/profile/domain/entities/profile_entity.dart';
import 'package:academic_life/features/profile/domain/entities/profile_photo_source.dart';
import 'package:academic_life/features/profile/domain/repository.dart';

class UpdateProfilePhotoUseCase {
  final ProfileRepository repository;

  UpdateProfilePhotoUseCase({required this.repository});

  Future<ProfileEntity> call(PickedProfilePhoto photo) {
    return repository.updateProfilePhoto(photo);
  }
}
