import 'package:academic_life/features/profile/data/datasources/profile_permission_data_source.dart';
import 'package:academic_life/features/profile/domain/entities/profile_photo_source.dart';
import 'package:flutter/foundation.dart' show TargetPlatform;
import 'package:flutter_test/flutter_test.dart';
import 'package:permission_handler/permission_handler.dart';

void main() {
  test('Camera permission maps granted, denied, and permanentlyDenied', () async {
    final grantedDs = ProfilePermissionDataSource(
      isWebOverride: false,
      platformOverride: TargetPlatform.android,
      requestPermission: (p) async {
        expect(p, Permission.camera);
        return PermissionStatus.granted;
      },
    );
    expect(
      await grantedDs.requestMediaPermission(ProfilePhotoSource.camera),
      ProfilePermissionStatus.granted,
    );

    final deniedDs = ProfilePermissionDataSource(
      isWebOverride: false,
      platformOverride: TargetPlatform.android,
      requestPermission: (_) async => PermissionStatus.denied,
    );
    expect(
      await deniedDs.requestMediaPermission(ProfilePhotoSource.camera),
      ProfilePermissionStatus.denied,
    );

    final permanentDs = ProfilePermissionDataSource(
      isWebOverride: false,
      platformOverride: TargetPlatform.iOS,
      requestPermission: (_) async => PermissionStatus.permanentlyDenied,
    );
    expect(
      await permanentDs.requestMediaPermission(ProfilePhotoSource.camera),
      ProfilePermissionStatus.permanentlyDenied,
    );
  });

  test('Gallery permission accepts limited on iOS and falls back to storage on Android', () async {
    final iosLimited = ProfilePermissionDataSource(
      isWebOverride: false,
      platformOverride: TargetPlatform.iOS,
      requestPermission: (p) async {
        expect(p, Permission.photos);
        return PermissionStatus.limited;
      },
    );
    expect(
      await iosLimited.requestMediaPermission(ProfilePhotoSource.gallery),
      ProfilePermissionStatus.granted,
    );

    final requested = <Permission>[];
    final androidFallback = ProfilePermissionDataSource(
      isWebOverride: false,
      platformOverride: TargetPlatform.android,
      requestPermission: (p) async {
        requested.add(p);
        if (p == Permission.photos) return PermissionStatus.denied;
        if (p == Permission.storage) return PermissionStatus.granted;
        return PermissionStatus.denied;
      },
    );
    expect(
      await androidFallback.requestMediaPermission(ProfilePhotoSource.gallery),
      ProfilePermissionStatus.granted,
    );
    expect(requested, [Permission.photos, Permission.storage]);
  });

  test('Storage permission checks storage then photos on Android 13+ and photos on iOS', () async {
    final requestedAndroid = <Permission>[];
    final androidStorageFallback = ProfilePermissionDataSource(
      isWebOverride: false,
      platformOverride: TargetPlatform.android,
      requestPermission: (p) async {
        requestedAndroid.add(p);
        if (p == Permission.storage) return PermissionStatus.denied;
        if (p == Permission.photos) return PermissionStatus.granted;
        return PermissionStatus.denied;
      },
    );

    expect(
      await androidStorageFallback.requestMediaPermission(
        ProfilePhotoSource.storage,
      ),
      ProfilePermissionStatus.granted,
    );
    expect(requestedAndroid, [Permission.storage, Permission.photos]);

    final androidPermanent = ProfilePermissionDataSource(
      isWebOverride: false,
      platformOverride: TargetPlatform.android,
      requestPermission: (p) async {
        if (p == Permission.storage) return PermissionStatus.denied;
        return PermissionStatus.permanentlyDenied;
      },
    );
    expect(
      await androidPermanent.requestMediaPermission(
        ProfilePhotoSource.storage,
      ),
      ProfilePermissionStatus.permanentlyDenied,
    );

    var settingsOpened = false;
    final iosSettings = ProfilePermissionDataSource(
      isWebOverride: false,
      platformOverride: TargetPlatform.iOS,
      requestPermission: (p) async {
        expect(p, Permission.photos);
        return PermissionStatus.granted;
      },
      openSettings: () async {
        settingsOpened = true;
        return true;
      },
    );
    expect(
      await iosSettings.requestMediaPermission(ProfilePhotoSource.storage),
      ProfilePermissionStatus.granted,
    );
    expect(await iosSettings.openDeviceSettings(), isTrue);
    expect(settingsOpened, isTrue);
  });
}
