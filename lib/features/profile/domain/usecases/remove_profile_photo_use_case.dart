import 'package:academic_life/features/profile/domain/entities/profile_entity.dart';
import 'package:academic_life/features/profile/domain/repository.dart';

class RemoveProfilePhotoUseCase {
  final ProfileRepository repository;

  RemoveProfilePhotoUseCase({required this.repository});

  Future<ProfileEntity> call() => repository.removeProfilePhoto();
}
