import 'package:academic_life/features/profile/data/datasources/profile_firebase_data_source.dart';
import 'package:academic_life/features/profile/data/datasources/profile_image_picker_data_source.dart';
import 'package:academic_life/features/profile/data/datasources/profile_permission_data_source.dart';
import 'package:academic_life/features/profile/data/models/profile_model.dart';
import 'package:academic_life/features/profile/domain/entities/profile_entity.dart';
import 'package:academic_life/features/profile/domain/entities/profile_photo_source.dart';
import 'package:academic_life/features/profile/domain/repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileFirebaseDataSource firebaseDataSource;
  final ProfilePermissionDataSource permissionDataSource;
  final ProfileImagePickerDataSource imagePickerDataSource;

  ProfileRepositoryImpl({
    required this.firebaseDataSource,
    required this.permissionDataSource,
    required this.imagePickerDataSource,
  });

  @override
  Future<ProfileEntity> getProfile() async {
    final model = await firebaseDataSource.getProfile();
    return model.toEntity();
  }

  @override
  Stream<ProfileEntity> watchProfile() {
    return firebaseDataSource.watchProfile().map((model) => model.toEntity());
  }

  @override
  Future<ProfileEntity> updateProfile(ProfileEntity profile) async {
    final updated = await firebaseDataSource.updateProfile(
      ProfileModel.fromEntity(profile),
    );
    return updated.toEntity();
  }

  @override
  Future<ProfileEntity> updateProfilePhoto(PickedProfilePhoto photo) async {
    final updated = await firebaseDataSource.updateProfilePhoto(
      photo.bytes,
      fileName: photo.fileName,
    );
    return updated.toEntity();
  }

  @override
  Future<ProfileEntity> removeProfilePhoto() async {
    final updated = await firebaseDataSource.removeProfilePhoto();
    return updated.toEntity();
  }

  @override
  Future<ProfilePermissionStatus> requestMediaPermission(
    ProfilePhotoSource source,
  ) {
    return permissionDataSource.requestMediaPermission(source);
  }

  @override
  Future<bool> openDeviceSettings() {
    return permissionDataSource.openDeviceSettings();
  }

  @override
  Future<PickedProfilePhoto?> pickImage(ProfilePhotoSource source) {
    return imagePickerDataSource.pickImage(source);
  }

  @override
  Future<void> signOut() {
    return firebaseDataSource.signOut();
  }
}
