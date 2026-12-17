import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/profile/domain/entities/profile_photo_source.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class ProfilePhotoPickerSheet extends StatelessWidget {
  final bool hasPhoto;
  final ValueChanged<ProfilePhotoSource> onSourceSelected;
  final VoidCallback? onRemovePhoto;

  const ProfilePhotoPickerSheet({
    super.key,
    required this.hasPhoto,
    required this.onSourceSelected,
    this.onRemovePhoto,
  });

  static Future<void> show(
    BuildContext context, {
    required bool hasPhoto,
    required ValueChanged<ProfilePhotoSource> onSourceSelected,
    VoidCallback? onRemovePhoto,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
      ),
      builder: (_) => ProfilePhotoPickerSheet(
        hasPhoto: hasPhoto,
        onSourceSelected: onSourceSelected,
        onRemovePhoto: onRemovePhoto,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          width: 44.0,
          height: 4.0,
          decoration: BoxDecoration(
            color: colorScheme.outlineVariant,
            borderRadius: BorderRadius.circular(9999.0),
          ),
        ).centered().withPadding(const EdgeInsets.symmetric(vertical: 12.0)),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.profilePhotoSheetTitle,
              style: AppTextStyle.bold18.copyWith(color: colorScheme.onSurface),
            ),
            const SizedBox(height: 4.0),
            Text(
              l10n.profilePhotoSheetSubtitle,
              style: AppTextStyle.normal12.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ).withPadding(const EdgeInsets.symmetric(horizontal: 20.0)),
        const SizedBox(height: 16.0),
        _SourceOptionTile(
          icon: Icons.photo_camera_outlined,
          iconBg: colorScheme.primaryFixed,
          iconColor: colorScheme.primary,
          label: l10n.profilePhotoSourceCamera,
          onTap: () {
            Navigator.of(context).pop();
            onSourceSelected(ProfilePhotoSource.camera);
          },
        ),
        _SourceOptionTile(
          icon: Icons.photo_library_outlined,
          iconBg: colorScheme.secondaryFixed,
          iconColor: colorScheme.onSecondaryFixed,
          label: l10n.profilePhotoSourceGallery,
          onTap: () {
            Navigator.of(context).pop();
            onSourceSelected(ProfilePhotoSource.gallery);
          },
        ),
        _SourceOptionTile(
          icon: Icons.folder_open_outlined,
          iconBg: colorScheme.tertiaryFixed,
          iconColor: colorScheme.onTertiaryFixed,
          label: l10n.profilePhotoSourceStorage,
          onTap: () {
            Navigator.of(context).pop();
            onSourceSelected(ProfilePhotoSource.storage);
          },
        ),
        if (hasPhoto && onRemovePhoto != null) ...[
          Divider(
            height: 16.0,
            color: colorScheme.outlineVariant.withValues(alpha: 0.5),
          ).withPadding(const EdgeInsets.symmetric(horizontal: 20.0)),
          _SourceOptionTile(
            icon: Icons.delete_outline,
            iconBg: colorScheme.errorContainer,
            iconColor: colorScheme.error,
            label: l10n.profilePhotoRemoveAction,
            isDestructive: true,
            onTap: () {
              Navigator.of(context).pop();
              onRemovePhoto!();
            },
          ),
        ],
        const SizedBox(height: 16.0),
      ],
    ).safeArea();
  }
}

class _SourceOptionTile extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String label;
  final bool isDestructive;
  final VoidCallback onTap;

  const _SourceOptionTile({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.label,
    required this.onTap,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 40.0,
            height: 40.0,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Icon(icon, size: 20.0, color: iconColor),
          ),
          const SizedBox(width: 14.0),
          Text(
            label,
            style: AppTextStyle.bold14.copyWith(
              color: isDestructive ? colorScheme.error : colorScheme.onSurface,
            ),
          ).expanded(),
          Icon(
            Icons.chevron_right,
            size: 20.0,
            color: colorScheme.outline,
          ),
        ],
      ).withPadding(
        const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      ),
    );
  }
}
