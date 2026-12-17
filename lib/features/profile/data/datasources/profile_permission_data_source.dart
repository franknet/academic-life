import 'package:academic_life/features/profile/domain/entities/profile_photo_source.dart';
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:permission_handler/permission_handler.dart';

class ProfilePermissionDataSource {
  final Future<PermissionStatus> Function(Permission permission)
  _requestPermission;
  final Future<bool> Function() _openSettings;
  final bool? isWebOverride;
  final TargetPlatform? platformOverride;

  ProfilePermissionDataSource({
    Future<PermissionStatus> Function(Permission permission)? requestPermission,
    Future<bool> Function()? openSettings,
    this.isWebOverride,
    this.platformOverride,
  }) : _requestPermission =
           requestPermission ?? ((permission) => permission.request()),
       _openSettings = openSettings ?? openAppSettings;

  bool get _isWeb => isWebOverride ?? kIsWeb;

  TargetPlatform get _platform => platformOverride ?? defaultTargetPlatform;

  Future<ProfilePermissionStatus> requestMediaPermission(
    ProfilePhotoSource source,
  ) async {
    if (_isWeb) return ProfilePermissionStatus.granted;

    return switch (source) {
      ProfilePhotoSource.camera => _requestCameraPermission(),
      ProfilePhotoSource.gallery => _requestGalleryPermission(),
      ProfilePhotoSource.storage => _requestStoragePermission(),
    };
  }

  Future<bool> openDeviceSettings() => _openSettings();

  Future<ProfilePermissionStatus> _requestCameraPermission() async {
    final status = await _requestPermission(Permission.camera);
    return _mapStatus(status);
  }

  Future<ProfilePermissionStatus> _requestGalleryPermission() async {
    final photosStatus = await _requestPermission(Permission.photos);
    if (photosStatus.isGranted || photosStatus.isLimited) {
      return ProfilePermissionStatus.granted;
    }

    if (_platform == TargetPlatform.android) {
      final storageStatus = await _requestPermission(Permission.storage);
      if (storageStatus.isGranted) {
        return ProfilePermissionStatus.granted;
      }
      if (photosStatus.isPermanentlyDenied ||
          photosStatus.isRestricted ||
          storageStatus.isPermanentlyDenied ||
          storageStatus.isRestricted) {
        return ProfilePermissionStatus.permanentlyDenied;
      }
      return ProfilePermissionStatus.denied;
    }

    return _mapStatus(photosStatus, allowLimited: true);
  }

  Future<ProfilePermissionStatus> _requestStoragePermission() async {
    if (_platform == TargetPlatform.iOS || _platform == TargetPlatform.macOS) {
      final photosStatus = await _requestPermission(Permission.photos);
      return _mapStatus(photosStatus, allowLimited: true);
    }

    final storageStatus = await _requestPermission(Permission.storage);
    if (storageStatus.isGranted) {
      return ProfilePermissionStatus.granted;
    }

    // Android 13+ (API 33+) replaces READ_EXTERNAL_STORAGE with READ_MEDIA_IMAGES.
    if (_platform == TargetPlatform.android) {
      final photosStatus = await _requestPermission(Permission.photos);
      if (photosStatus.isGranted || photosStatus.isLimited) {
        return ProfilePermissionStatus.granted;
      }
      if (photosStatus.isPermanentlyDenied ||
          photosStatus.isRestricted ||
          storageStatus.isPermanentlyDenied ||
          storageStatus.isRestricted) {
        return ProfilePermissionStatus.permanentlyDenied;
      }
      return ProfilePermissionStatus.denied;
    }

    return _mapStatus(storageStatus);
  }

  ProfilePermissionStatus _mapStatus(
    PermissionStatus status, {
    bool allowLimited = false,
  }) {
    if (status.isGranted || (allowLimited && status.isLimited)) {
      return ProfilePermissionStatus.granted;
    }
    if (status.isPermanentlyDenied || status.isRestricted) {
      return ProfilePermissionStatus.permanentlyDenied;
    }
    return ProfilePermissionStatus.denied;
  }
}
