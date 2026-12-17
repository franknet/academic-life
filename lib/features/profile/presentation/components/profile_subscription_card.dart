import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_product_ids.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_purchase_entity.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class ProfileSubscriptionCard extends StatelessWidget {
  final SubscriptionPurchaseEntity? activeSubscription;
  final bool isTablet;
  final VoidCallback onManageSubscription;

  const ProfileSubscriptionCard({
    super.key,
    required this.activeSubscription,
    required this.isTablet,
    required this.onManageSubscription,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    final isActive = activeSubscription?.isActive ?? false;
    final isPending = activeSubscription?.isPending ?? false;
    final isAnnual =
        activeSubscription?.productId == SubscriptionProductIds.annual;

    final badgeText = isActive
        ? l10n.profilePlanStatusActive
        : (isPending ? l10n.profilePlanStatusPending : l10n.profilePlanStatusFree);
    final badgeBg = isActive
        ? colorScheme.tertiaryFixed.withValues(alpha: 0.65)
        : (isPending
              ? colorScheme.secondaryContainer
              : colorScheme.surfaceContainer);
    final badgeFg = isActive
        ? colorScheme.onTertiaryFixed
        : (isPending
              ? colorScheme.onSecondaryContainer
              : colorScheme.onSurfaceVariant);

    final planTitle = (isActive || isPending)
        ? l10n.profilePlanPremiumName
        : l10n.profilePlanFreeName;
    final planPrice = (isActive || isPending)
        ? (isAnnual ? 'R\$ 189,90 / ano' : 'R\$ 19,90 / mês')
        : l10n.profilePlanFreePrice;

    final statusHint = isActive
        ? l10n.profilePlanActiveStoreHint
        : (isPending ? l10n.profilePlanPendingHint : l10n.profilePlanFreeHint);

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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: isTablet ? 40.0 : 36.0,
                height: isTablet ? 40.0 : 36.0,
                decoration: BoxDecoration(
                  color: colorScheme.primaryFixed.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Icon(
                  Icons.workspace_premium,
                  size: isTablet ? 22.0 : 20.0,
                  color: colorScheme.primary,
                ),
              ),
              const SizedBox(width: 12.0),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.profileContractedPlanTitle,
                    style: (isTablet ? AppTextStyle.bold18 : AppTextStyle.bold14)
                        .copyWith(color: colorScheme.onSurface),
                  ),
                  Text(
                    l10n.profileContractedPlanSubtitle,
                    style: AppTextStyle.normal12.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ).expanded(),
              const SizedBox(width: 8.0),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 4.0,
                ),
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(9999.0),
                ),
                child: Text(
                  badgeText.toUpperCase(),
                  style: AppTextStyle.bold12.copyWith(color: badgeFg),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16.0),
          Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  planTitle,
                  style: AppTextStyle.bold16.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 2.0),
                Text(
                  planPrice,
                  style: AppTextStyle.bold14.copyWith(
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 10.0),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      isPending
                          ? Icons.hourglass_top
                          : (isActive ? Icons.verified : Icons.auto_awesome),
                      size: 16.0,
                      color: colorScheme.primary,
                    ).withPadding(const EdgeInsets.only(top: 1.0)),
                    const SizedBox(width: 8.0),
                    Text(
                      statusHint,
                      style: AppTextStyle.normal12.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ).expanded(),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),
          SizedBox(
            height: 44.0,
            child: FilledButton.icon(
              onPressed: onManageSubscription,
              style: FilledButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
              icon: const Icon(Icons.tune, size: 18.0),
              label: Text(
                l10n.profileManageSubscription,
                style: AppTextStyle.bold14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
