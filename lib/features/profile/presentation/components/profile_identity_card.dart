import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/profile/domain/entities/profile_entity.dart';
import 'package:academic_life/features/profile/presentation/components/profile_avatar.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class ProfileIdentityCard extends StatelessWidget {
  final ProfileEntity profile;
  final bool isTablet;
  final bool isUpdatingPhoto;
  final VoidCallback onChangePhotoTap;
  final VoidCallback onEditProfileTap;

  const ProfileIdentityCard({
    super.key,
    required this.profile,
    required this.isTablet,
    required this.isUpdatingPhoto,
    required this.onChangePhotoTap,
    required this.onEditProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: EdgeInsets.all(isTablet ? 24.0 : 16.0),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.6),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10.0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: isTablet
          ? _buildTabletLayout(context, colorScheme, l10n)
          : _buildMobileLayout(context, colorScheme, l10n),
    );
  }

  Widget _buildMobileLayout(
    BuildContext context,
    ColorScheme colorScheme,
    AppLocalizations l10n,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            ProfileAvatar(
              name: profile.name,
              initials: profile.initials,
              photoBase64: profile.photoBase64,
              avatarUrl: profile.avatarUrl,
              size: 72.0,
              isLoading: isUpdatingPhoto,
              showCameraButton: true,
              onCameraTap: onChangePhotoTap,
            ),
            const SizedBox(width: 16.0),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  profile.name.isNotEmpty
                      ? profile.name
                      : l10n.profileNotInformed,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.bold18.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 2.0),
                Text(
                  profile.email,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.normal14.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ).expanded(),
          ],
        ),
        const SizedBox(height: 16.0),
        SizedBox(
          height: 42.0,
          child: FilledButton.tonalIcon(
            onPressed: onEditProfileTap,
            style: FilledButton.styleFrom(
              backgroundColor: colorScheme.surfaceContainer,
              foregroundColor: colorScheme.onSurface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
            ),
            icon: Icon(Icons.edit, size: 18.0, color: colorScheme.primary),
            label: Text(
              l10n.profileEditPersonalData,
              style: AppTextStyle.bold14,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTabletLayout(
    BuildContext context,
    ColorScheme colorScheme,
    AppLocalizations l10n,
  ) {
    final ra = profile.registrationNumber?.trim();

    return Row(
      children: [
        ProfileAvatar(
          name: profile.name,
          initials: profile.initials,
          photoBase64: profile.photoBase64,
          avatarUrl: profile.avatarUrl,
          size: 80.0,
          isLoading: isUpdatingPhoto,
          showCameraButton: true,
          onCameraTap: onChangePhotoTap,
        ),
        const SizedBox(width: 20.0),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              profile.name.isNotEmpty ? profile.name : l10n.profileNotInformed,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyle.bold20.copyWith(color: colorScheme.onSurface),
            ),
            const SizedBox(height: 2.0),
            Text(
              profile.email,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyle.normal14.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8.0),
            Wrap(
              spacing: 8.0,
              runSpacing: 6.0,
              children: [
                if (ra != null && ra.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10.0,
                      vertical: 4.0,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer.withValues(
                        alpha: 0.45,
                      ),
                      borderRadius: BorderRadius.circular(9999.0),
                    ),
                    child: Text(
                      l10n.profileRaBadge(ra),
                      style: AppTextStyle.bold12.copyWith(
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10.0,
                    vertical: 4.0,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.tertiaryFixed.withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(9999.0),
                  ),
                  child: Text(
                    l10n.profileActiveEnrollment,
                    style: AppTextStyle.bold12.copyWith(
                      color: colorScheme.onTertiaryFixed,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ).expanded(),
        const SizedBox(width: 16.0),
        FilledButton.tonalIcon(
          onPressed: onEditProfileTap,
          style: FilledButton.styleFrom(
            backgroundColor: colorScheme.surfaceContainer,
            foregroundColor: colorScheme.onSurface,
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 12.0,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
          ),
          icon: Icon(Icons.edit, size: 18.0, color: colorScheme.primary),
          label: Text(l10n.profileEditDataShort, style: AppTextStyle.bold14),
        ),
      ],
    );
  }
}
