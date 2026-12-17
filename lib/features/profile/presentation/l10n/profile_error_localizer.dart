import 'package:academic_life/features/profile/domain/entities/profile_exception.dart';
import 'package:academic_life/l10n/app_localizations.dart';

enum ProfileUiError {
  emptyName,
  unauthenticated,
  loadFailed,
  updateFailed,
  photoUploadFailed,
  imageTooLarge,
  permissionDenied,
  permissionPermanentlyDenied,
  signOutFailed,
  unknown;

  static ProfileUiError fromException(ProfileErrorType type) => switch (type) {
    ProfileErrorType.unauthenticated => ProfileUiError.unauthenticated,
    ProfileErrorType.loadFailed => ProfileUiError.loadFailed,
    ProfileErrorType.updateFailed => ProfileUiError.updateFailed,
    ProfileErrorType.photoUploadFailed => ProfileUiError.photoUploadFailed,
    ProfileErrorType.imageTooLarge => ProfileUiError.imageTooLarge,
    ProfileErrorType.permissionDenied => ProfileUiError.permissionDenied,
    ProfileErrorType.permissionPermanentlyDenied =>
      ProfileUiError.permissionPermanentlyDenied,
    ProfileErrorType.signOutFailed => ProfileUiError.signOutFailed,
    ProfileErrorType.unknown => ProfileUiError.unknown,
  };

  String localize(AppLocalizations l10n) => switch (this) {
    ProfileUiError.emptyName => l10n.profileErrorEmptyName,
    ProfileUiError.unauthenticated => l10n.profileErrorUnauthenticated,
    ProfileUiError.loadFailed => l10n.profileErrorLoadFailed,
    ProfileUiError.updateFailed => l10n.profileErrorUpdateFailed,
    ProfileUiError.photoUploadFailed => l10n.profileErrorPhotoUploadFailed,
    ProfileUiError.imageTooLarge => l10n.profileErrorImageTooLarge,
    ProfileUiError.permissionDenied => l10n.profileErrorPermissionDenied,
    ProfileUiError.permissionPermanentlyDenied =>
      l10n.profileErrorPermissionPermanentlyDenied,
    ProfileUiError.signOutFailed => l10n.profileErrorSignOutFailed,
    ProfileUiError.unknown => l10n.profileErrorUnknown,
  };
}

enum ProfileUiFeedback {
  profileUpdated,
  photoUpdated,
  photoRemoved;

  String localize(AppLocalizations l10n) => switch (this) {
    ProfileUiFeedback.profileUpdated => l10n.profileFeedbackUpdated,
    ProfileUiFeedback.photoUpdated => l10n.profileFeedbackPhotoUpdated,
    ProfileUiFeedback.photoRemoved => l10n.profileFeedbackPhotoRemoved,
  };
}
