import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:academic_life/features/profile/domain/entities/profile_entity.dart';
import 'package:academic_life/features/profile/domain/entities/profile_photo_source.dart';
import 'package:academic_life/features/profile/domain/repository.dart';
import 'package:academic_life/features/profile/domain/usecases/get_profile_use_case.dart';
import 'package:academic_life/features/profile/domain/usecases/open_profile_app_settings_use_case.dart';
import 'package:academic_life/features/profile/domain/usecases/pick_profile_image_use_case.dart';
import 'package:academic_life/features/profile/domain/usecases/remove_profile_photo_use_case.dart';
import 'package:academic_life/features/profile/domain/usecases/request_profile_media_permission_use_case.dart';
import 'package:academic_life/features/profile/domain/usecases/sign_out_profile_use_case.dart';
import 'package:academic_life/features/profile/domain/usecases/update_profile_photo_use_case.dart';
import 'package:academic_life/features/profile/domain/usecases/update_profile_use_case.dart';
import 'package:academic_life/features/profile/domain/usecases/watch_profile_use_case.dart';
import 'package:academic_life/features/profile/presentation/bloc/profile/profile_bloc.dart';
import 'package:academic_life/features/profile/presentation/bloc/profile/profile_event.dart';
import 'package:academic_life/features/profile/presentation/bloc/profile/profile_state.dart';
import 'package:academic_life/features/profile/presentation/l10n/profile_error_localizer.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_billing_cycle.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_product_entity.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_product_ids.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_purchase_entity.dart';
import 'package:academic_life/features/subscription/domain/repository.dart';
import 'package:academic_life/features/subscription/domain/usecases/watch_active_subscription_use_case.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeProfileRepository implements ProfileRepository {
  ProfileEntity currentProfile = const ProfileEntity(
    id: 'uid-1',
    name: 'Lucas Ferreira',
    email: 'lucas@usp.br',
    institution: 'USP',
    course: 'Engenharia de Software',
  );

  ProfilePermissionStatus permissionToReturn = ProfilePermissionStatus.granted;
  PickedProfilePhoto? pickedPhotoToReturn;
  bool openSettingsCalled = false;
  bool signOutCalled = false;

  final StreamController<ProfileEntity> profileController =
      StreamController<ProfileEntity>.broadcast();

  @override
  Future<ProfileEntity> getProfile() async => currentProfile;

  @override
  Stream<ProfileEntity> watchProfile() => profileController.stream;

  @override
  Future<ProfileEntity> updateProfile(ProfileEntity profile) async {
    currentProfile = profile;
    return currentProfile;
  }

  @override
  Future<ProfileEntity> updateProfilePhoto(PickedProfilePhoto photo) async {
    currentProfile = currentProfile.copyWith(
      photoBase64: base64Encode(photo.bytes),
    );
    return currentProfile;
  }

  @override
  Future<ProfileEntity> removeProfilePhoto() async {
    currentProfile = currentProfile.copyWith(
      clearPhotoBase64: true,
      clearAvatarUrl: true,
    );
    return currentProfile;
  }

  @override
  Future<ProfilePermissionStatus> requestMediaPermission(
    ProfilePhotoSource source,
  ) async => permissionToReturn;

  @override
  Future<bool> openDeviceSettings() async {
    openSettingsCalled = true;
    return true;
  }

  @override
  Future<PickedProfilePhoto?> pickImage(ProfilePhotoSource source) async =>
      pickedPhotoToReturn;

  @override
  Future<void> signOut() async {
    signOutCalled = true;
  }

  Future<void> dispose() async {
    await profileController.close();
  }
}

class _FakeSubscriptionRepository implements SubscriptionRepository {
  final StreamController<SubscriptionPurchaseEntity?> activeController =
      StreamController<SubscriptionPurchaseEntity?>.broadcast();

  @override
  Stream<SubscriptionPurchaseEntity?> watchActiveSubscription() =>
      activeController.stream;

  @override
  Future<void> completePurchase(SubscriptionPurchaseEntity purchase) async {}

  @override
  void dispose() {
    activeController.close();
  }

  @override
  Future<SubscriptionPurchaseEntity?> getLatestSubscription() async => null;

  @override
  Future<List<SubscriptionProductEntity>> getProducts() async => const [
    SubscriptionProductEntity(
      id: SubscriptionProductIds.annual,
      title: 'Premium Anual',
      description: 'Anual',
      formattedPrice: 'R\$ 189,90',
      rawPrice: 189.90,
      currencyCode: 'BRL',
      billingCycle: SubscriptionBillingCycle.annual,
    ),
  ];

  @override
  Future<bool> isStoreAvailable() async => true;

  @override
  Future<void> purchaseSubscription(SubscriptionProductEntity product) async {}

  @override
  Stream<SubscriptionPurchaseEntity> get purchaseStream =>
      const Stream.empty();

  @override
  Future<void> restorePurchases() async {}

  @override
  Future<void> savePurchase(SubscriptionPurchaseEntity purchase) async {}
}

ProfileBloc _buildBloc(
  _FakeProfileRepository profileRepo,
  _FakeSubscriptionRepository subRepo,
) {
  return ProfileBloc(
    getProfileUseCase: GetProfileUseCase(repository: profileRepo),
    watchProfileUseCase: WatchProfileUseCase(repository: profileRepo),
    updateProfileUseCase: UpdateProfileUseCase(repository: profileRepo),
    requestMediaPermissionUseCase: RequestProfileMediaPermissionUseCase(
      repository: profileRepo,
    ),
    openAppSettingsUseCase: OpenProfileAppSettingsUseCase(
      repository: profileRepo,
    ),
    pickImageUseCase: PickProfileImageUseCase(repository: profileRepo),
    updateProfilePhotoUseCase: UpdateProfilePhotoUseCase(
      repository: profileRepo,
    ),
    removeProfilePhotoUseCase: RemoveProfilePhotoUseCase(
      repository: profileRepo,
    ),
    signOutProfileUseCase: SignOutProfileUseCase(repository: profileRepo),
    watchActiveSubscriptionUseCase: WatchActiveSubscriptionUseCase(
      repository: subRepo,
    ),
  );
}

void main() {
  late _FakeProfileRepository profileRepo;
  late _FakeSubscriptionRepository subRepo;
  late ProfileBloc bloc;

  setUp(() {
    profileRepo = _FakeProfileRepository();
    subRepo = _FakeSubscriptionRepository();
    bloc = _buildBloc(profileRepo, subRepo);
  });

  tearDown(() async {
    await bloc.close();
    await profileRepo.dispose();
    subRepo.dispose();
  });

  test('loads profile and updates subscription status from stream', () async {
    bloc.add(const ProfileInitializedEvent());
    await Future<void>.delayed(Duration.zero);

    expect(bloc.state.status, ProfilePageStatus.loaded);
    expect(bloc.state.profile?.name, 'Lucas Ferreira');
    expect(bloc.state.activeSubscription, isNull);

    final purchase = SubscriptionPurchaseEntity(
      purchaseId: 'sub-1',
      productId: SubscriptionProductIds.annual,
      userId: 'uid-1',
      status: SubscriptionPurchaseStatus.purchased,
      platform: 'android',
      updatedAt: DateTime.utc(2026, 12, 17),
    );
    subRepo.activeController.add(purchase);
    await Future<void>.delayed(Duration.zero);

    expect(bloc.state.activeSubscription, purchase);
  });

  test('updates profile fields and validates non-empty name', () async {
    bloc.add(const ProfileInitializedEvent());
    await Future<void>.delayed(Duration.zero);

    bloc.add(
      ProfileUpdateSubmittedEvent(
        profileRepo.currentProfile.copyWith(name: '   '),
      ),
    );
    await Future<void>.delayed(Duration.zero);
    expect(bloc.state.error, ProfileUiError.emptyName);

    final updated = profileRepo.currentProfile.copyWith(
      name: 'Lucas Silva',
      campus: 'Butanta',
    );
    bloc.add(ProfileUpdateSubmittedEvent(updated));
    await Future<void>.delayed(Duration.zero);

    expect(bloc.state.status, ProfilePageStatus.loaded);
    expect(bloc.state.profile?.name, 'Lucas Silva');
    expect(bloc.state.profile?.campus, 'Butanta');
    expect(bloc.state.feedback, ProfileUiFeedback.profileUpdated);
  });

  test('picks and saves photo when permission is granted, and removes photo', () async {
    bloc.add(const ProfileInitializedEvent());
    await Future<void>.delayed(Duration.zero);

    final bytes = Uint8List.fromList([1, 2, 3, 4]);
    profileRepo.permissionToReturn = ProfilePermissionStatus.granted;
    profileRepo.pickedPhotoToReturn = PickedProfilePhoto(
      bytes: bytes,
      fileName: 'avatar.jpg',
    );

    bloc.add(const ProfilePhotoPickRequestedEvent(ProfilePhotoSource.gallery));
    await Future<void>.delayed(Duration.zero);

    expect(bloc.state.status, ProfilePageStatus.loaded);
    expect(bloc.state.profile?.photoBase64, base64Encode(bytes));
    expect(bloc.state.feedback, ProfileUiFeedback.photoUpdated);

    bloc.add(const ProfilePhotoRemovedEvent());
    await Future<void>.delayed(Duration.zero);

    expect(bloc.state.profile?.photoBase64, isNull);
    expect(bloc.state.feedback, ProfileUiFeedback.photoRemoved);
  });

  test('handles permission denied, canceled picker, and permanently denied settings flow', () async {
    bloc.add(const ProfileInitializedEvent());
    await Future<void>.delayed(Duration.zero);

    profileRepo.permissionToReturn = ProfilePermissionStatus.denied;
    bloc.add(const ProfilePhotoPickRequestedEvent(ProfilePhotoSource.camera));
    await Future<void>.delayed(Duration.zero);
    expect(bloc.state.error, ProfileUiError.permissionDenied);

    profileRepo.permissionToReturn = ProfilePermissionStatus.permanentlyDenied;
    bloc.add(const ProfilePhotoPickRequestedEvent(ProfilePhotoSource.storage));
    await Future<void>.delayed(Duration.zero);
    expect(bloc.state.permanentlyDeniedSource, ProfilePhotoSource.storage);
    expect(bloc.state.error, ProfileUiError.permissionPermanentlyDenied);

    bloc.add(const ProfileOpenSettingsRequestedEvent());
    await Future<void>.delayed(Duration.zero);
    expect(profileRepo.openSettingsCalled, isTrue);
    expect(bloc.state.permanentlyDeniedSource, isNull);

    profileRepo.permissionToReturn = ProfilePermissionStatus.granted;
    profileRepo.pickedPhotoToReturn = null;
    bloc.add(const ProfilePhotoPickRequestedEvent(ProfilePhotoSource.gallery));
    await Future<void>.delayed(Duration.zero);
    expect(bloc.state.status, ProfilePageStatus.loaded);
    expect(bloc.state.error, isNull);
  });

  test('signs out cleanly and emits signedOut state', () async {
    bloc.add(const ProfileInitializedEvent());
    await Future<void>.delayed(Duration.zero);

    bloc.add(const ProfileSignOutRequestedEvent());
    await Future<void>.delayed(Duration.zero);

    expect(profileRepo.signOutCalled, isTrue);
    expect(bloc.state.status, ProfilePageStatus.signedOut);
  });
}
