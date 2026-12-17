import 'package:academic_life/features/profile/domain/entities/profile_photo_source.dart';
import 'package:academic_life/features/profile/domain/repository.dart';

class RequestProfileMediaPermissionUseCase {
  final ProfileRepository repository;

  RequestProfileMediaPermissionUseCase({required this.repository});

  Future<ProfilePermissionStatus> call(ProfilePhotoSource source) {
    return repository.requestMediaPermission(source);
  }
}
