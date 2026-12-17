import 'package:academic_life/features/profile/domain/entities/profile_photo_source.dart';
import 'package:academic_life/features/profile/domain/repository.dart';

class PickProfileImageUseCase {
  final ProfileRepository repository;

  PickProfileImageUseCase({required this.repository});

  Future<PickedProfilePhoto?> call(ProfilePhotoSource source) {
    return repository.pickImage(source);
  }
}
