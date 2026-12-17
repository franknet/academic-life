import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class SubscriptionFreeCard extends StatelessWidget {
  final bool isTablet;
  final bool isPremiumActive;

  const SubscriptionFreeCard({
    super.key,
    required this.isTablet,
    required this.isPremiumActive,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final cardPadding = isTablet ? 28.0 : 20.0;

    final features = [
      l10n.subscriptionFreeFeatureManualDisciplines,
      l10n.subscriptionFreeFeatureGrades,
      l10n.subscriptionFreeFeatureCalculator,
      l10n.subscriptionFreeFeatureCalendar,
      l10n.subscriptionFreeFeaturePayments,
      l10n.subscriptionFreeFeatureDashboard,
    ];

    final checkColor = isTablet ? colorScheme.primary : colorScheme.tertiary;

    return Container(
      padding: EdgeInsets.all(cardPadding),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.45),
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.subscriptionFreeTitle,
                    style: isTablet
                        ? AppTextStyle.bold24.copyWith(
                            color: colorScheme.onSurface,
                          )
                        : AppTextStyle.bold20.copyWith(
                            color: colorScheme.onSurface,
                          ),
                  ),
                  if (isTablet)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 4.0,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(9999.0),
                      ),
                      child: Text(
                        l10n.subscriptionFreeBadge,
                        style: AppTextStyle.bold12.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 6.0),
              Text(
                l10n.subscriptionFreeSubtitle,
                style: AppTextStyle.normal14.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 18.0),
              if (isTablet)
                Container(
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerLow.withValues(
                      alpha: 0.65,
                    ),
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.subscriptionFreePrice,
                        style: AppTextStyle.bold24.copyWith(
                          fontSize: 34.0,
                          color: colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 4.0),
                      Text(
                        l10n.subscriptionFreePriceNote,
                        style: AppTextStyle.normal12.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                )
              else
                Text(
                  l10n.subscriptionFreePrice,
                  style: AppTextStyle.bold24.copyWith(
                    fontSize: 30.0,
                    color: colorScheme.onSurface,
                  ),
                ),
              const SizedBox(height: 20.0),
              ...features.map(
                (feature) => Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.check_circle,
                      size: 20.0,
                      color: checkColor,
                    ).withPadding(const EdgeInsets.only(top: 1.0)),
                    const SizedBox(width: 10.0),
                    Text(
                      feature,
                      style: AppTextStyle.normal14.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ).expanded(),
                  ],
                ).withPadding(const EdgeInsets.only(bottom: 12.0)),
              ),
            ],
          ),
          const SizedBox(height: 8.0),
          SizedBox(
            height: 44.0,
            child: FilledButton.tonal(
              onPressed: null,
              style: FilledButton.styleFrom(
                backgroundColor: colorScheme.surfaceContainer,
                disabledBackgroundColor: colorScheme.surfaceContainer,
                disabledForegroundColor: colorScheme.onSurfaceVariant,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (!isPremiumActive) ...[
                    const Icon(Icons.check, size: 18.0),
                    const SizedBox(width: 8.0),
                  ],
                  Text(
                    isPremiumActive
                        ? l10n.subscriptionBasicPlanLabel
                        : l10n.subscriptionCurrentPlan,
                    style: AppTextStyle.bold14,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
