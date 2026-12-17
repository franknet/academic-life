import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class SubscriptionStatusBanner extends StatelessWidget {
  final bool isPending;

  const SubscriptionStatusBanner({super.key, required this.isPending});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    final backgroundColor = isPending
        ? colorScheme.secondaryContainer.withValues(alpha: 0.35)
        : colorScheme.tertiaryFixed.withValues(alpha: 0.55);
    final foregroundColor = isPending
        ? colorScheme.onSecondaryContainer
        : colorScheme.onTertiaryFixed;
    final icon = isPending ? Icons.hourglass_top : Icons.verified;
    final message = isPending
        ? l10n.subscriptionStatusPendingBanner
        : l10n.subscriptionStatusActiveBanner;

    return Container(
      padding: const EdgeInsets.all(14.0),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(14.0),
        border: Border.all(
          color: foregroundColor.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20.0, color: foregroundColor),
          const SizedBox(width: 12.0),
          Text(
            message,
            style: AppTextStyle.bold12.copyWith(color: foregroundColor),
          ).expanded(),
        ],
      ),
    );
  }
}
