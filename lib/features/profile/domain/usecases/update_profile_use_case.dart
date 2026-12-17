import 'package:academic_life/features/profile/domain/entities/profile_entity.dart';
import 'package:academic_life/features/profile/domain/repository.dart';

class UpdateProfileUseCase {
  final ProfileRepository repository;

  UpdateProfileUseCase({required this.repository});

  Future<ProfileEntity> call(ProfileEntity profile) {
    return repository.updateProfile(profile);
  }
}
