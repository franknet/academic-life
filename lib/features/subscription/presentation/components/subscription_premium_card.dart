import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_billing_cycle.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_product_entity.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class SubscriptionPremiumCard extends StatelessWidget {
  final SubscriptionBillingCycle selectedCycle;
  final SubscriptionProductEntity? selectedProduct;
  final SubscriptionProductEntity? monthlyProduct;
  final SubscriptionProductEntity? annualProduct;
  final bool isTablet;
  final bool isProcessing;
  final bool isPremiumActive;
  final bool isPurchasePending;
  final VoidCallback onSubscribe;

  const SubscriptionPremiumCard({
    super.key,
    required this.selectedCycle,
    required this.selectedProduct,
    required this.monthlyProduct,
    required this.annualProduct,
    required this.isTablet,
    required this.isProcessing,
    required this.isPremiumActive,
    required this.isPurchasePending,
    required this.onSubscribe,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final isAnnual = selectedCycle == SubscriptionBillingCycle.annual;
    final discount = annualProduct?.discountPercentage ?? 20;

    final displayPrice =
        selectedProduct?.formattedPrice ??
        (isAnnual ? 'R\$ 189,90' : 'R\$ 19,90');
    final periodLabel = isAnnual
        ? l10n.subscriptionPeriodYear
        : l10n.subscriptionPeriodMonth;
    final subnote = isAnnual
        ? l10n.subscriptionAnnualSubnote(
            monthlyProduct?.formattedPrice ?? 'R\$ 19,90',
          )
        : l10n.subscriptionMonthlySubnote(
            annualProduct?.formattedPrice ?? 'R\$ 189,90',
            discount,
          );

    final features = [
      l10n.subscriptionPremiumFeatureAllFree,
      l10n.subscriptionPremiumFeatureAutoImport,
      l10n.subscriptionPremiumFeatureSync,
      l10n.subscriptionPremiumFeatureAdvancedCharts,
      l10n.subscriptionPremiumFeatureCourseHistory,
      l10n.subscriptionPremiumFeatureFinancialReports,
      l10n.subscriptionPremiumFeatureAdvancedIndicators,
      l10n.subscriptionPremiumFeatureAdFree,
    ];

    final cardPadding = isTablet ? 28.0 : 20.0;
    final isDisabled = isProcessing || isPremiumActive || isPurchasePending;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: colorScheme.primary.withValues(alpha: 0.16),
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.primary.withValues(alpha: 0.08),
            blurRadius: 16.0,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top Accent Strip
              Container(
                height: 6.0,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      colorScheme.primary,
                      colorScheme.primaryContainer,
                      colorScheme.secondaryContainer,
                    ],
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.workspace_premium,
                                color: colorScheme.primary,
                                size: 22.0,
                              ),
                              const SizedBox(width: 8.0),
                              Text(
                                l10n.subscriptionPremiumTitle,
                                style: isTablet
                                    ? AppTextStyle.bold24.copyWith(
                                        color: colorScheme.onSurface,
                                      )
                                    : AppTextStyle.bold20.copyWith(
                                        color: colorScheme.onSurface,
                                      ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4.0),
                          Text(
                            l10n.subscriptionPremiumSubtitle,
                            style: AppTextStyle.normal14.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ).expanded(),
                      const SizedBox(width: 8.0),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12.0,
                          vertical: 5.0,
                        ),
                        decoration: BoxDecoration(
                          color: colorScheme.primary,
                          borderRadius: BorderRadius.circular(9999.0),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (isTablet) ...[
                              Icon(
                                Icons.star,
                                size: 14.0,
                                color: colorScheme.onPrimary,
                              ),
                              const SizedBox(width: 4.0),
                            ],
                            Text(
                              l10n.subscriptionMostPopular,
                              style: AppTextStyle.bold12.copyWith(
                                color: colorScheme.onPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20.0),
                  // Price box
                  Container(
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: isTablet
                          ? colorScheme.primaryFixed.withValues(alpha: 0.35)
                          : colorScheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          crossAxisAlignment: WrapCrossAlignment.end,
                          spacing: 6.0,
                          children: [
                            Text(
                              displayPrice,
                              style: AppTextStyle.bold24.copyWith(
                                fontSize: isTablet ? 34.0 : 30.0,
                                color: isTablet
                                    ? colorScheme.primary
                                    : colorScheme.onSurface,
                              ),
                            ),
                            Text(
                              periodLabel,
                              style: AppTextStyle.normal14.copyWith(
                                color: isTablet
                                    ? colorScheme.onPrimaryFixedVariant
                                    : colorScheme.onSurfaceVariant,
                              ),
                            ).withPadding(const EdgeInsets.only(bottom: 4.0)),
                          ],
                        ),
                        const SizedBox(height: 4.0),
                        Text(
                          subnote,
                          style: AppTextStyle.normal12.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20.0),
                  // Features
                  ...features.asMap().entries.map((entry) {
                    final isFirst = entry.key == 0;
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.check_circle,
                          size: 20.0,
                          color: colorScheme.primary,
                        ).withPadding(const EdgeInsets.only(top: 1.0)),
                        const SizedBox(width: 10.0),
                        Text(
                          entry.value,
                          style:
                              (isFirst && isTablet
                                      ? AppTextStyle.bold14
                                      : AppTextStyle.normal14)
                                  .copyWith(color: colorScheme.onSurface),
                        ).expanded(),
                      ],
                    ).withPadding(const EdgeInsets.only(bottom: 12.0));
                  }),
                ],
              ).withPadding(
                EdgeInsets.fromLTRB(cardPadding, cardPadding, cardPadding, 8.0),
              ),
            ],
          ),
          // CTA Button
          SizedBox(
            height: 48.0,
            child: FilledButton(
              onPressed: isDisabled ? null : onSubscribe,
              style: FilledButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (isProcessing) ...[
                    SizedBox(
                      width: 18.0,
                      height: 18.0,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.0,
                        color: colorScheme.onPrimary,
                      ),
                    ),
                    const SizedBox(width: 10.0),
                    Text(
                      l10n.subscriptionProcessingCta,
                      style: AppTextStyle.bold14,
                    ),
                  ] else if (isPremiumActive) ...[
                    const Icon(Icons.check, size: 18.0),
                    const SizedBox(width: 8.0),
                    Text(
                      l10n.subscriptionCurrentPlan,
                      style: AppTextStyle.bold14,
                    ),
                  ] else if (isPurchasePending) ...[
                    const Icon(Icons.hourglass_top, size: 18.0),
                    const SizedBox(width: 8.0),
                    Text(
                      l10n.subscriptionPendingCta,
                      style: AppTextStyle.bold14,
                    ),
                  ] else ...[
                    Text(
                      l10n.subscriptionSubscribeCta,
                      style: AppTextStyle.bold14,
                    ),
                    const SizedBox(width: 8.0),
                    const Icon(Icons.arrow_forward, size: 18.0),
                  ],
                ],
              ),
            ),
          ).withPadding(
            EdgeInsets.fromLTRB(cardPadding, 8.0, cardPadding, cardPadding),
          ),
        ],
      ),
    );
  }
}
