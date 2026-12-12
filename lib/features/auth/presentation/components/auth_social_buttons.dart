import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class AuthSocialButtons extends StatelessWidget {
  final VoidCallback onGoogleTap;
  final VoidCallback onAppleTap;
  final bool isLoading;

  const AuthSocialButtons({
    super.key,
    required this.onGoogleTap,
    required this.onAppleTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return Column(
      children: [
        Row(
          children: [
            Divider(color: colorScheme.surfaceContainerHigh, height: 1).expanded(),
            Text(
              l10n.authOrContinueWith,
              style: AppTextStyle.bold12.copyWith(
                color: colorScheme.outline,
                fontSize: 11,
                letterSpacing: 0.6,
              ),
            ).withPadding(const EdgeInsets.symmetric(horizontal: 12)),
            Divider(color: colorScheme.surfaceContainerHigh, height: 1).expanded(),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _SocialButton(
              label: l10n.authProviderGoogle,
              icon: Icon(
                Icons.g_mobiledata_rounded,
                size: 24,
                color: colorScheme.primary,
              ),
              onTap: isLoading ? null : onGoogleTap,
            ).expanded(),
            const SizedBox(width: 8),
            _SocialButton(
              label: l10n.authProviderApple,
              icon: Icon(Icons.apple, size: 20, color: colorScheme.onSurface),
              onTap: isLoading ? null : onAppleTap,
            ).expanded(),
          ],
        ),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  final String label;
  final Widget icon;
  final VoidCallback? onTap;

  const _SocialButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      color: colorScheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          height: 44,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              icon,
              const SizedBox(width: 8),
              Text(
                label,
                style: AppTextStyle.bold12.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
