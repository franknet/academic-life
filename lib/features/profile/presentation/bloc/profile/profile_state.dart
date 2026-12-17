import 'package:academic_life/features/profile/domain/entities/profile_entity.dart';
import 'package:academic_life/features/profile/domain/entities/profile_photo_source.dart';
import 'package:academic_life/features/profile/presentation/l10n/profile_error_localizer.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_purchase_entity.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

enum ProfilePageStatus {
  initial,
  loading,
  loaded,
  saving,
  updatingPhoto,
  signingOut,
  signedOut,
  error,
}

@immutable
class ProfileState extends Equatable {
  final ProfilePageStatus status;
  final ProfileEntity? profile;
  final SubscriptionPurchaseEntity? activeSubscription;
  final ProfileUiError? error;
  final ProfileUiFeedback? feedback;
  final ProfilePhotoSource? permanentlyDeniedSource;

  const ProfileState({
    this.status = ProfilePageStatus.initial,
    this.profile,
    this.activeSubscription,
    this.error,
    this.feedback,
    this.permanentlyDeniedSource,
  });

  bool get isBusy =>
      status == ProfilePageStatus.saving ||
      status == ProfilePageStatus.updatingPhoto ||
      status == ProfilePageStatus.signingOut;

  ProfileState copyWith({
    ProfilePageStatus? status,
    ProfileEntity? profile,
    bool clearProfile = false,
    SubscriptionPurchaseEntity? activeSubscription,
    bool clearActiveSubscription = false,
    ProfileUiError? error,
    bool clearError = false,
    ProfileUiFeedback? feedback,
    bool clearFeedback = false,
    ProfilePhotoSource? permanentlyDeniedSource,
    bool clearPermanentlyDeniedSource = false,
  }) {
    return ProfileState(
      status: status ?? this.status,
      profile: clearProfile ? null : (profile ?? this.profile),
      activeSubscription: clearActiveSubscription
          ? null
          : (activeSubscription ?? this.activeSubscription),
      error: clearError ? null : (error ?? this.error),
      feedback: clearFeedback ? null : (feedback ?? this.feedback),
      permanentlyDeniedSource: clearPermanentlyDeniedSource
          ? null
          : (permanentlyDeniedSource ?? this.permanentlyDeniedSource),
    );
  }

  @override
  List<Object?> get props => [
    status,
    profile,
    activeSubscription,
    error,
    feedback,
    permanentlyDeniedSource,
  ];
}
