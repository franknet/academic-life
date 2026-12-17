import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class SubscriptionFooter extends StatelessWidget {
  final bool isRestoring;
  final VoidCallback onRestorePurchases;
  final VoidCallback? onTermsTap;
  final VoidCallback? onPrivacyTap;

  const SubscriptionFooter({
    super.key,
    required this.isRestoring,
    required this.onRestorePurchases,
    this.onTermsTap,
    this.onPrivacyTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          l10n.subscriptionCancelAnytime,
          textAlign: TextAlign.center,
          style: AppTextStyle.bold12.copyWith(color: colorScheme.onSurface),
        ),
        const SizedBox(height: 8.0),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8.0,
          runSpacing: 4.0,
          children: [
            TextButton(
              onPressed: onTermsTap ?? () {},
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 6.0),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                l10n.subscriptionTermsOfUse,
                style: AppTextStyle.normal12.copyWith(
                  color: colorScheme.primary,
                ),
              ),
            ),
            Text(
              '•',
              style: AppTextStyle.normal12.copyWith(
                color: colorScheme.outlineVariant,
              ),
            ),
            TextButton(
              onPressed: onPrivacyTap ?? () {},
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 6.0),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                l10n.subscriptionPrivacyPolicy,
                style: AppTextStyle.normal12.copyWith(
                  color: colorScheme.primary,
                ),
              ),
            ),
            Text(
              '•',
              style: AppTextStyle.normal12.copyWith(
                color: colorScheme.outlineVariant,
              ),
            ),
            TextButton(
              onPressed: isRestoring ? null : onRestorePurchases,
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 6.0),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                l10n.subscriptionRestorePurchases,
                style: AppTextStyle.bold12.copyWith(color: colorScheme.primary),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6.0),
        Text(
          l10n.subscriptionStoreProcessedNotice,
          textAlign: TextAlign.center,
          style: AppTextStyle.normal12.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    ).withPadding(const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0));
  }
}
