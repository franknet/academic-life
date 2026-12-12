import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/auth/domain/entities/saved_credential_entity.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class SavedCredentialCard extends StatelessWidget {
  final SavedCredentialEntity credential;
  final VoidCallback onSwitchAccount;

  const SavedCredentialCard({
    super.key,
    required this.credential,
    required this.onSwitchAccount,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    final subtitleParts = [
      if (credential.course != null && credential.course!.isNotEmpty)
        credential.course!,
      if (credential.institution != null && credential.institution!.isNotEmpty)
        credential.institution!,
    ];

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.4),
        ),
      ),
      child: Row(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: colorScheme.primaryContainer,
                backgroundImage:
                    credential.avatarUrl != null &&
                        credential.avatarUrl!.isNotEmpty
                    ? NetworkImage(credential.avatarUrl!)
                    : null,
                child:
                    credential.avatarUrl == null ||
                        credential.avatarUrl!.isEmpty
                    ? Text(
                        _initials(credential.name),
                        style: AppTextStyle.bold16.copyWith(
                          color: colorScheme.onPrimaryContainer,
                        ),
                      )
                    : null,
              ),
              Positioned(
                bottom: -2,
                right: -2,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    color: colorScheme.tertiary,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: colorScheme.surfaceContainerLowest,
                      width: 2,
                    ),
                  ),
                  child: Icon(
                    Icons.check,
                    size: 10,
                    color: colorScheme.onTertiary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                credential.name,
                style: AppTextStyle.bold16.copyWith(
                  color: colorScheme.onSurface,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (subtitleParts.isNotEmpty)
                Text(
                  subtitleParts.join(' • '),
                  style: AppTextStyle.normal12.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              if (credential.registrationNumber != null &&
                  credential.registrationNumber!.isNotEmpty)
                Text(
                  l10n.authRegistrationPrefix(credential.registrationNumber!),
                  style: AppTextStyle.normal12.copyWith(
                    color: colorScheme.outline,
                    fontSize: 11,
                  ),
                ),
            ],
          ).expanded(),
          InkWell(
            onTap: onSwitchAccount,
            borderRadius: BorderRadius.circular(12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.swap_horiz, size: 20, color: colorScheme.primary),
                const SizedBox(height: 2),
                Text(
                  l10n.authSwitchAccount,
                  style: AppTextStyle.bold12.copyWith(
                    color: colorScheme.primary,
                    fontSize: 10,
                  ),
                ),
              ],
            ).withPadding(const EdgeInsets.all(8)),
          ),
        ],
      ),
    );
  }

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'AL';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }
}
