import 'package:academic_life/features/profile/domain/entities/profile_entity.dart';
import 'package:academic_life/features/profile/domain/entities/profile_photo_source.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_purchase_entity.dart';
import 'package:equatable/equatable.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

class ProfileInitializedEvent extends ProfileEvent {
  const ProfileInitializedEvent();
}

class ProfileDataChangedEvent extends ProfileEvent {
  final ProfileEntity profile;

  const ProfileDataChangedEvent(this.profile);

  @override
  List<Object?> get props => [profile];
}

class ProfileSubscriptionChangedEvent extends ProfileEvent {
  final SubscriptionPurchaseEntity? subscription;

  const ProfileSubscriptionChangedEvent(this.subscription);

  @override
  List<Object?> get props => [subscription];
}

class ProfileUpdateSubmittedEvent extends ProfileEvent {
  final ProfileEntity updatedProfile;

  const ProfileUpdateSubmittedEvent(this.updatedProfile);

  @override
  List<Object?> get props => [updatedProfile];
}

class ProfilePhotoPickRequestedEvent extends ProfileEvent {
  final ProfilePhotoSource source;

  const ProfilePhotoPickRequestedEvent(this.source);

  @override
  List<Object?> get props => [source];
}

class ProfilePhotoRemovedEvent extends ProfileEvent {
  const ProfilePhotoRemovedEvent();
}

class ProfileOpenSettingsRequestedEvent extends ProfileEvent {
  const ProfileOpenSettingsRequestedEvent();
}

class ProfileSignOutRequestedEvent extends ProfileEvent {
  const ProfileSignOutRequestedEvent();
}

class ProfileFeedbackClearedEvent extends ProfileEvent {
  const ProfileFeedbackClearedEvent();
}
