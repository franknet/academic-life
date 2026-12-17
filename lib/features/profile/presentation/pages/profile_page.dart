import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/profile/domain/entities/profile_entity.dart';
import 'package:academic_life/features/profile/domain/entities/profile_photo_source.dart';
import 'package:academic_life/features/profile/presentation/bloc/profile/profile_bloc.dart';
import 'package:academic_life/features/profile/presentation/bloc/profile/profile_event.dart';
import 'package:academic_life/features/profile/presentation/bloc/profile/profile_state.dart';
import 'package:academic_life/features/profile/presentation/components/profile_academic_card.dart';
import 'package:academic_life/features/profile/presentation/components/profile_avatar.dart';
import 'package:academic_life/features/profile/presentation/components/profile_edit_dialog.dart';
import 'package:academic_life/features/profile/presentation/components/profile_identity_card.dart';
import 'package:academic_life/features/profile/presentation/components/profile_logout_section.dart';
import 'package:academic_life/features/profile/presentation/components/profile_photo_picker_sheet.dart';
import 'package:academic_life/features/profile/presentation/components/profile_subscription_card.dart';
import 'package:academic_life/features/profile/presentation/l10n/profile_error_localizer.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/main_navigation.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  static const String _appVersion = '1.0.0 (1)';

  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(const ProfileInitializedEvent());
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final isTablet = MediaQuery.sizeOf(context).width >= 900;

    return BlocConsumer<ProfileBloc, ProfileState>(
      listenWhen: (previous, current) =>
          previous.status != current.status ||
          previous.error != current.error ||
          previous.feedback != current.feedback ||
          previous.permanentlyDeniedSource != current.permanentlyDeniedSource,
      listener: (context, state) {
        if (state.status == ProfilePageStatus.signedOut) {
          context.go(MainNavigation.login);
          return;
        }

        if (state.permanentlyDeniedSource != null) {
          _showPermissionDialog(
            context,
            source: state.permanentlyDeniedSource!,
          );
          return;
        }

        if (state.error != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(state.error!.localize(l10n)),
                backgroundColor: colorScheme.error,
              ),
            );
          context.read<ProfileBloc>().add(const ProfileFeedbackClearedEvent());
        } else if (state.feedback != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(state.feedback!.localize(l10n)),
                backgroundColor: colorScheme.tertiary,
              ),
            );
          context.read<ProfileBloc>().add(const ProfileFeedbackClearedEvent());
        }
      },
      builder: (context, state) {
        final profile = state.profile;

        if (state.status == ProfilePageStatus.loading && profile == null) {
          return Scaffold(
            backgroundColor: colorScheme.surface,
            body: const CircularProgressIndicator().centered(),
          );
        }

        if (state.status == ProfilePageStatus.error && profile == null) {
          return Scaffold(
            backgroundColor: colorScheme.surface,
            body: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.error_outline, size: 48.0, color: colorScheme.error),
                const SizedBox(height: 12.0),
                Text(
                  (state.error ?? ProfileUiError.loadFailed).localize(l10n),
                  textAlign: TextAlign.center,
                  style: AppTextStyle.normal14.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 16.0),
                FilledButton(
                  onPressed: () {
                    context.read<ProfileBloc>().add(
                      const ProfileInitializedEvent(),
                    );
                  },
                  child: Text(
                    l10n.subscriptionRetryAction,
                    style: AppTextStyle.bold14,
                  ),
                ),
              ],
            ).withPadding(const EdgeInsets.all(24.0)).centered(),
          );
        }

        if (profile == null) {
          return Scaffold(
            backgroundColor: colorScheme.surface,
            body: const SizedBox.shrink(),
          );
        }

        return Scaffold(
          backgroundColor: colorScheme.surface,
          appBar: isTablet
              ? _buildTabletAppBar(context, state, profile)
              : _buildMobileAppBar(context, profile),
          body: isTablet
              ? _buildTabletBody(context, state, profile)
              : _buildMobileBody(context, state, profile),
        );
      },
    );
  }

  PreferredSizeWidget _buildMobileAppBar(
    BuildContext context,
    ProfileEntity profile,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return AppBar(
      backgroundColor: colorScheme.surfaceContainerLowest,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      title: Row(
        children: [
          Container(
            width: 36.0,
            height: 36.0,
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Icon(Icons.school, size: 20.0, color: colorScheme.primary),
          ),
          const SizedBox(width: 10.0),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.appTitle.toUpperCase(),
                style: AppTextStyle.bold12.copyWith(
                  color: colorScheme.primary,
                  fontSize: 11.0,
                ),
              ),
              Text(
                l10n.profileTitle,
                style: AppTextStyle.bold18.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        ProfileAvatar(
          name: profile.name,
          initials: profile.initials,
          photoBase64: profile.photoBase64,
          avatarUrl: profile.avatarUrl,
          size: 34.0,
        ).withPadding(const EdgeInsets.only(right: 16.0)),
      ],
    );
  }

  PreferredSizeWidget _buildTabletAppBar(
    BuildContext context,
    ProfileState state,
    ProfileEntity profile,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final semester = profile.currentSemester?.trim();

    return AppBar(
      backgroundColor: colorScheme.surfaceContainerLowest,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      toolbarHeight: 80.0,
      centerTitle: false,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.profileStudentTitle,
            style: AppTextStyle.bold22.copyWith(color: colorScheme.onSurface),
          ),
          const SizedBox(height: 2.0),
          Text(
            l10n.profileStudentSubtitle,
            style: AppTextStyle.normal12.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
      actions: [
        if (semester != null && semester.isNotEmpty)
          Container(
            margin: const EdgeInsets.symmetric(vertical: 18.0),
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(12.0),
              border: Border.all(
                color: colorScheme.outlineVariant.withValues(alpha: 0.6),
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.school, size: 18.0, color: colorScheme.primary),
                const SizedBox(width: 8.0),
                Text(
                  semester,
                  style: AppTextStyle.bold12.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(width: 8.0),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8.0,
                    vertical: 2.0,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.tertiaryFixed.withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(9999.0),
                  ),
                  child: Text(
                    l10n.profileCurrentSemesterBadge.toUpperCase(),
                    style: AppTextStyle.bold12.copyWith(
                      fontSize: 10.0,
                      color: colorScheme.onTertiaryFixed,
                    ),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(width: 12.0),
        OutlinedButton.icon(
          onPressed: state.status == ProfilePageStatus.signingOut
              ? null
              : () => _showTabletSignOutDialog(context),
          style: OutlinedButton.styleFrom(
            backgroundColor: colorScheme.surfaceContainerLowest,
            foregroundColor: colorScheme.error,
            side: BorderSide(color: colorScheme.error.withValues(alpha: 0.35)),
            padding: const EdgeInsets.symmetric(
              horizontal: 14.0,
              vertical: 10.0,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
          ),
          icon: const Icon(Icons.logout, size: 18.0),
          label: Text(l10n.profileLogoutShort, style: AppTextStyle.bold12),
        ).withPadding(const EdgeInsets.only(right: 24.0)),
      ],
    );
  }

  Widget _buildMobileBody(
    BuildContext context,
    ProfileState state,
    ProfileEntity profile,
  ) {
    final isUpdatingPhoto = state.status == ProfilePageStatus.updatingPhoto;
    final isSigningOut = state.status == ProfilePageStatus.signingOut;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ProfileIdentityCard(
            profile: profile,
            isTablet: false,
            isUpdatingPhoto: isUpdatingPhoto,
            onChangePhotoTap: () => _openPhotoPicker(context, profile),
            onEditProfileTap: () =>
                _openEditProfile(context, profile, isTablet: false),
          ),
          const SizedBox(height: 16.0),
          ProfileAcademicCard(profile: profile, isTablet: false),
          const SizedBox(height: 16.0),
          ProfileSubscriptionCard(
            activeSubscription: state.activeSubscription,
            isTablet: false,
            onManageSubscription: () =>
                context.push(MainNavigation.subscription),
          ),
          const SizedBox(height: 20.0),
          ProfileLogoutSection(
            isSigningOut: isSigningOut,
            versionLabel: _appVersion,
            onConfirmSignOut: () => context.read<ProfileBloc>().add(
              const ProfileSignOutRequestedEvent(),
            ),
          ),
        ],
      ).safeArea(),
    );
  }

  Widget _buildTabletBody(
    BuildContext context,
    ProfileState state,
    ProfileEntity profile,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final isUpdatingPhoto = state.status == ProfilePageStatus.updatingPhoto;

    return Column(
      children: [
        SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ProfileIdentityCard(
                      profile: profile,
                      isTablet: true,
                      isUpdatingPhoto: isUpdatingPhoto,
                      onChangePhotoTap: () =>
                          _openPhotoPicker(context, profile),
                      onEditProfileTap: () =>
                          _openEditProfile(context, profile, isTablet: true),
                    ),
                    const SizedBox(height: 24.0),
                    ProfileAcademicCard(profile: profile, isTablet: true),
                  ],
                ).expanded(flex: 7),
                const SizedBox(width: 24.0),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ProfileSubscriptionCard(
                      activeSubscription: state.activeSubscription,
                      isTablet: true,
                      onManageSubscription: () =>
                          context.push(MainNavigation.subscription),
                    ),
                  ],
                ).expanded(flex: 5),
              ],
            ),
          ).centered(),
        ).expanded(),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 24.0),
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(
                color: colorScheme.outlineVariant.withValues(alpha: 0.45),
              ),
            ),
          ),
          child: Text(
            l10n.profileVersionFooter(_appVersion),
            textAlign: TextAlign.center,
            style: AppTextStyle.normal12.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }

  void _openPhotoPicker(BuildContext context, ProfileEntity profile) {
    final bloc = context.read<ProfileBloc>();
    ProfilePhotoPickerSheet.show(
      context,
      hasPhoto: profile.hasPhoto,
      onSourceSelected: (source) {
        bloc.add(ProfilePhotoPickRequestedEvent(source));
      },
      onRemovePhoto: profile.hasPhoto
          ? () => bloc.add(const ProfilePhotoRemovedEvent())
          : null,
    );
  }

  void _openEditProfile(
    BuildContext context,
    ProfileEntity profile, {
    required bool isTablet,
  }) {
    ProfileEditDialog.show(
      context,
      profile: profile,
      isTablet: isTablet,
      onChangePhotoTap: () {
        final latest =
            context.read<ProfileBloc>().state.profile ?? profile;
        _openPhotoPicker(context, latest);
      },
    );
  }

  Future<void> _showPermissionDialog(
    BuildContext context, {
    required ProfilePhotoSource source,
  }) async {
    final l10n = AppLocalizations.of(context);
    final bloc = context.read<ProfileBloc>();

    final message = switch (source) {
      ProfilePhotoSource.camera => l10n.profilePermissionCameraMessage,
      ProfilePhotoSource.gallery => l10n.profilePermissionGalleryMessage,
      ProfilePhotoSource.storage => l10n.profilePermissionStorageMessage,
    };

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          l10n.profilePermissionDialogTitle,
          style: AppTextStyle.bold18,
        ),
        content: Text(message, style: AppTextStyle.normal14),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              bloc.add(const ProfileFeedbackClearedEvent());
            },
            child: Text(l10n.profileCancelAction, style: AppTextStyle.bold14),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              bloc.add(const ProfileOpenSettingsRequestedEvent());
            },
            child: Text(
              l10n.profileOpenSettingsAction,
              style: AppTextStyle.bold14,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showTabletSignOutDialog(BuildContext context) async {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final bloc = context.read<ProfileBloc>();

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          l10n.profileLogoutConfirmTitle,
          style: AppTextStyle.bold18,
        ),
        content: Text(
          l10n.profileLogoutConfirmMessage,
          style: AppTextStyle.normal14,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.profileCancelAction, style: AppTextStyle.bold14),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: colorScheme.error,
              foregroundColor: colorScheme.onError,
            ),
            onPressed: () {
              Navigator.of(dialogContext).pop();
              bloc.add(const ProfileSignOutRequestedEvent());
            },
            child: Text(
              l10n.profileLogoutConfirmAction,
              style: AppTextStyle.bold14,
            ),
          ),
        ],
      ),
    );
  }
}
