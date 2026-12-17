import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class SubscriptionComparisonTable extends StatelessWidget {
  final bool isTablet;

  const SubscriptionComparisonTable({super.key, required this.isTablet});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    final rows = [
      l10n.subscriptionComparisonAutoImport,
      l10n.subscriptionComparisonAdvancedAnalytics,
      l10n.subscriptionComparisonAcademicHistory,
      l10n.subscriptionComparisonFinancialReports,
      l10n.subscriptionComparisonAdFree,
    ];

    return Container(
      padding: EdgeInsets.all(isTablet ? 24.0 : 20.0),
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
        children: [
          Text(
            l10n.subscriptionComparisonTitle,
            style: isTablet
                ? AppTextStyle.bold20.copyWith(color: colorScheme.onSurface)
                : AppTextStyle.bold16.copyWith(color: colorScheme.onSurface),
          ),
          if (isTablet) ...[
            const SizedBox(height: 4.0),
            Text(
              l10n.subscriptionComparisonSubtitle,
              style: AppTextStyle.normal12.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
          const SizedBox(height: 16.0),
          ClipRRect(
            borderRadius: BorderRadius.circular(12.0),
            child: Column(
              children: [
                // Header
                Container(
                  color: colorScheme.surfaceContainer,
                  padding: EdgeInsets.symmetric(
                    horizontal: isTablet ? 20.0 : 12.0,
                    vertical: 12.0,
                  ),
                  child: Row(
                    children: [
                      Text(
                        l10n.subscriptionComparisonFeatureColumn.toUpperCase(),
                        style: AppTextStyle.bold12.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ).expanded(flex: 6),
                      Text(
                        l10n.subscriptionFreeTitle.toUpperCase(),
                        textAlign: TextAlign.center,
                        style: AppTextStyle.bold12.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ).expanded(flex: 3),
                      Text(
                        l10n.subscriptionPremiumTitle.toUpperCase(),
                        textAlign: TextAlign.center,
                        style: AppTextStyle.bold12.copyWith(
                          color: colorScheme.primary,
                        ),
                      ).expanded(flex: 3),
                    ],
                  ),
                ),
                // Rows
                ...rows.asMap().entries.map((entry) {
                  final index = entry.key;
                  final label = entry.value;
                  final rowBg = index.isEven
                      ? colorScheme.surfaceContainerLow.withValues(alpha: 0.55)
                      : colorScheme.surfaceContainerLowest;

                  return Container(
                    color: rowBg,
                    padding: EdgeInsets.symmetric(
                      horizontal: isTablet ? 20.0 : 12.0,
                      vertical: 14.0,
                    ),
                    child: Row(
                      children: [
                        Text(
                          label,
                          style:
                              (isTablet
                                      ? AppTextStyle.normal14
                                      : AppTextStyle.normal12)
                                  .copyWith(color: colorScheme.onSurface),
                        ).expanded(flex: 6),
                        Icon(
                          Icons.remove,
                          size: 18.0,
                          color: colorScheme.outline,
                        ).centered().expanded(flex: 3),
                        Icon(
                          Icons.check_circle,
                          size: 20.0,
                          color: colorScheme.primary,
                        ).centered().expanded(flex: 3),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
