import 'package:academic_life/features/profile/domain/entities/profile_entity.dart';
import 'package:academic_life/features/profile/domain/entities/profile_photo_source.dart';

abstract class ProfileRepository {
  Future<ProfileEntity> getProfile();

  Stream<ProfileEntity> watchProfile();

  Future<ProfileEntity> updateProfile(ProfileEntity profile);

  Future<ProfileEntity> updateProfilePhoto(PickedProfilePhoto photo);

  Future<ProfileEntity> removeProfilePhoto();

  Future<ProfilePermissionStatus> requestMediaPermission(
    ProfilePhotoSource source,
  );

  Future<bool> openDeviceSettings();

  Future<PickedProfilePhoto?> pickImage(ProfilePhotoSource source);

  Future<void> signOut();
}
