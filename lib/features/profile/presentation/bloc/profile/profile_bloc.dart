import 'dart:async';

import 'package:academic_life/features/profile/domain/entities/profile_entity.dart';
import 'package:academic_life/features/profile/domain/entities/profile_exception.dart';
import 'package:academic_life/features/profile/domain/entities/profile_photo_source.dart';
import 'package:academic_life/features/profile/domain/usecases/get_profile_use_case.dart';
import 'package:academic_life/features/profile/domain/usecases/open_profile_app_settings_use_case.dart';
import 'package:academic_life/features/profile/domain/usecases/pick_profile_image_use_case.dart';
import 'package:academic_life/features/profile/domain/usecases/remove_profile_photo_use_case.dart';
import 'package:academic_life/features/profile/domain/usecases/request_profile_media_permission_use_case.dart';
import 'package:academic_life/features/profile/domain/usecases/sign_out_profile_use_case.dart';
import 'package:academic_life/features/profile/domain/usecases/update_profile_photo_use_case.dart';
import 'package:academic_life/features/profile/domain/usecases/update_profile_use_case.dart';
import 'package:academic_life/features/profile/domain/usecases/watch_profile_use_case.dart';
import 'package:academic_life/features/profile/presentation/bloc/profile/profile_event.dart';
import 'package:academic_life/features/profile/presentation/bloc/profile/profile_state.dart';
import 'package:academic_life/features/profile/presentation/l10n/profile_error_localizer.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_purchase_entity.dart';
import 'package:academic_life/features/subscription/domain/usecases/watch_active_subscription_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetProfileUseCase getProfileUseCase;
  final WatchProfileUseCase watchProfileUseCase;
  final UpdateProfileUseCase updateProfileUseCase;
  final RequestProfileMediaPermissionUseCase requestMediaPermissionUseCase;
  final OpenProfileAppSettingsUseCase openAppSettingsUseCase;
  final PickProfileImageUseCase pickImageUseCase;
  final UpdateProfilePhotoUseCase updateProfilePhotoUseCase;
  final RemoveProfilePhotoUseCase removeProfilePhotoUseCase;
  final SignOutProfileUseCase signOutProfileUseCase;
  final WatchActiveSubscriptionUseCase watchActiveSubscriptionUseCase;

  StreamSubscription<ProfileEntity>? _profileSub;
  StreamSubscription<SubscriptionPurchaseEntity?>? _subscriptionSub;

  ProfileBloc({
    required this.getProfileUseCase,
    required this.watchProfileUseCase,
    required this.updateProfileUseCase,
    required this.requestMediaPermissionUseCase,
    required this.openAppSettingsUseCase,
    required this.pickImageUseCase,
    required this.updateProfilePhotoUseCase,
    required this.removeProfilePhotoUseCase,
    required this.signOutProfileUseCase,
    required this.watchActiveSubscriptionUseCase,
  }) : super(const ProfileState()) {
    on<ProfileInitializedEvent>(_onInitialized);
    on<ProfileDataChangedEvent>(_onDataChanged);
    on<ProfileSubscriptionChangedEvent>(_onSubscriptionChanged);
    on<ProfileUpdateSubmittedEvent>(_onUpdateSubmitted);
    on<ProfilePhotoPickRequestedEvent>(_onPhotoPickRequested);
    on<ProfilePhotoRemovedEvent>(_onPhotoRemoved);
    on<ProfileOpenSettingsRequestedEvent>(_onOpenSettingsRequested);
    on<ProfileSignOutRequestedEvent>(_onSignOutRequested);
    on<ProfileFeedbackClearedEvent>(_onFeedbackCleared);
  }

  void _ensureListenersAttached() {
    _profileSub ??= watchProfileUseCase().listen(
      (profile) => add(ProfileDataChangedEvent(profile)),
      onError: (_) {},
    );
    _subscriptionSub ??= watchActiveSubscriptionUseCase().listen(
      (subscription) => add(ProfileSubscriptionChangedEvent(subscription)),
      onError: (_) {},
    );
  }

  Future<void> _onInitialized(
    ProfileInitializedEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(
      state.copyWith(
        status: ProfilePageStatus.loading,
        clearError: true,
        clearFeedback: true,
        clearPermanentlyDeniedSource: true,
      ),
    );

    _ensureListenersAttached();

    try {
      final profile = await getProfileUseCase();
      emit(
        state.copyWith(
          status: ProfilePageStatus.loaded,
          profile: profile,
          clearError: true,
        ),
      );
    } on ProfileException catch (e) {
      emit(
        state.copyWith(
          status: ProfilePageStatus.error,
          error: ProfileUiError.fromException(e.type),
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: ProfilePageStatus.error,
          error: ProfileUiError.unknown,
        ),
      );
    }
  }

  void _onDataChanged(
    ProfileDataChangedEvent event,
    Emitter<ProfileState> emit,
  ) {
    emit(
      state.copyWith(
        status: state.isBusy ? state.status : ProfilePageStatus.loaded,
        profile: event.profile,
      ),
    );
  }

  void _onSubscriptionChanged(
    ProfileSubscriptionChangedEvent event,
    Emitter<ProfileState> emit,
  ) {
    if (event.subscription == null) {
      emit(state.copyWith(clearActiveSubscription: true));
      return;
    }
    emit(state.copyWith(activeSubscription: event.subscription));
  }

  Future<void> _onUpdateSubmitted(
    ProfileUpdateSubmittedEvent event,
    Emitter<ProfileState> emit,
  ) async {
    if (event.updatedProfile.name.trim().isEmpty) {
      emit(
        state.copyWith(
          status: ProfilePageStatus.loaded,
          error: ProfileUiError.emptyName,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        status: ProfilePageStatus.saving,
        clearError: true,
        clearFeedback: true,
      ),
    );

    try {
      final updated = await updateProfileUseCase(event.updatedProfile);
      emit(
        state.copyWith(
          status: ProfilePageStatus.loaded,
          profile: updated,
          feedback: ProfileUiFeedback.profileUpdated,
        ),
      );
    } on ProfileException catch (e) {
      emit(
        state.copyWith(
          status: ProfilePageStatus.loaded,
          error: ProfileUiError.fromException(e.type),
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: ProfilePageStatus.loaded,
          error: ProfileUiError.updateFailed,
        ),
      );
    }
  }

  Future<void> _onPhotoPickRequested(
    ProfilePhotoPickRequestedEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(
      state.copyWith(
        clearError: true,
        clearFeedback: true,
        clearPermanentlyDeniedSource: true,
      ),
    );

    try {
      final permissionStatus = await requestMediaPermissionUseCase(event.source);
      if (permissionStatus == ProfilePermissionStatus.denied) {
        emit(
          state.copyWith(
            status: ProfilePageStatus.loaded,
            error: ProfileUiError.permissionDenied,
          ),
        );
        return;
      }

      if (permissionStatus == ProfilePermissionStatus.permanentlyDenied) {
        emit(
          state.copyWith(
            status: ProfilePageStatus.loaded,
            permanentlyDeniedSource: event.source,
            error: ProfileUiError.permissionPermanentlyDenied,
          ),
        );
        return;
      }

      final picked = await pickImageUseCase(event.source);
      if (picked == null) {
        emit(state.copyWith(status: ProfilePageStatus.loaded));
        return;
      }

      emit(state.copyWith(status: ProfilePageStatus.updatingPhoto));

      final updated = await updateProfilePhotoUseCase(picked);
      emit(
        state.copyWith(
          status: ProfilePageStatus.loaded,
          profile: updated,
          feedback: ProfileUiFeedback.photoUpdated,
        ),
      );
    } on ProfileException catch (e) {
      emit(
        state.copyWith(
          status: ProfilePageStatus.loaded,
          error: ProfileUiError.fromException(e.type),
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: ProfilePageStatus.loaded,
          error: ProfileUiError.photoUploadFailed,
        ),
      );
    }
  }

  Future<void> _onPhotoRemoved(
    ProfilePhotoRemovedEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(
      state.copyWith(
        status: ProfilePageStatus.updatingPhoto,
        clearError: true,
        clearFeedback: true,
      ),
    );

    try {
      final updated = await removeProfilePhotoUseCase();
      emit(
        state.copyWith(
          status: ProfilePageStatus.loaded,
          profile: updated,
          feedback: ProfileUiFeedback.photoRemoved,
        ),
      );
    } on ProfileException catch (e) {
      emit(
        state.copyWith(
          status: ProfilePageStatus.loaded,
          error: ProfileUiError.fromException(e.type),
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: ProfilePageStatus.loaded,
          error: ProfileUiError.photoUploadFailed,
        ),
      );
    }
  }

  Future<void> _onOpenSettingsRequested(
    ProfileOpenSettingsRequestedEvent event,
    Emitter<ProfileState> emit,
  ) async {
    await openAppSettingsUseCase();
    emit(
      state.copyWith(
        clearError: true,
        clearPermanentlyDeniedSource: true,
      ),
    );
  }

  Future<void> _onSignOutRequested(
    ProfileSignOutRequestedEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(
      state.copyWith(
        status: ProfilePageStatus.signingOut,
        clearError: true,
        clearFeedback: true,
      ),
    );

    try {
      await _profileSub?.cancel();
      await _subscriptionSub?.cancel();
      _profileSub = null;
      _subscriptionSub = null;
      await signOutProfileUseCase();
      emit(state.copyWith(status: ProfilePageStatus.signedOut));
    } on ProfileException catch (e) {
      emit(
        state.copyWith(
          status: ProfilePageStatus.loaded,
          error: ProfileUiError.fromException(e.type),
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: ProfilePageStatus.loaded,
          error: ProfileUiError.signOutFailed,
        ),
      );
    }
  }

  void _onFeedbackCleared(
    ProfileFeedbackClearedEvent event,
    Emitter<ProfileState> emit,
  ) {
    emit(
      state.copyWith(
        clearError: true,
        clearFeedback: true,
        clearPermanentlyDeniedSource: true,
      ),
    );
  }

  @override
  Future<void> close() async {
    await _profileSub?.cancel();
    await _subscriptionSub?.cancel();
    return super.close();
  }
}
