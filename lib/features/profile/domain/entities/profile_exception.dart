enum ProfileErrorType {
  unauthenticated,
  loadFailed,
  updateFailed,
  photoUploadFailed,
  imageTooLarge,
  permissionDenied,
  permissionPermanentlyDenied,
  signOutFailed,
  unknown,
}

class ProfileException implements Exception {
  final ProfileErrorType type;
  final String? message;

  const ProfileException(this.type, {this.message});

  @override
  String toString() {
    if (message == null || message!.isEmpty) {
      return 'ProfileException($type)';
    }
    return 'ProfileException($type, $message)';
  }
}
