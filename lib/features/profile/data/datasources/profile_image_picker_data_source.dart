import 'package:academic_life/features/profile/domain/entities/profile_photo_source.dart';
import 'package:image_picker/image_picker.dart';

class ProfileImagePickerDataSource {
  final ImagePicker _picker;

  ProfileImagePickerDataSource({ImagePicker? picker})
    : _picker = picker ?? ImagePicker();

  Future<PickedProfilePhoto?> pickImage(ProfilePhotoSource source) async {
    final imageSource = switch (source) {
      ProfilePhotoSource.camera => ImageSource.camera,
      ProfilePhotoSource.gallery ||
      ProfilePhotoSource.storage => ImageSource.gallery,
    };

    final file = await _picker.pickImage(
      source: imageSource,
      maxWidth: 512,
      maxHeight: 512,
      imageQuality: 75,
    );

    if (file == null) return null;

    final bytes = await file.readAsBytes();
    return PickedProfilePhoto(bytes: bytes, fileName: file.name);
  }
}
