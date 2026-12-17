import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class SubscriptionBenefitsSection extends StatelessWidget {
  final bool isTablet;

  const SubscriptionBenefitsSection({super.key, required this.isTablet});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    final items = [
      _BenefitItemData(
        icon: Icons.cloud_sync,
        iconBackground: colorScheme.primaryFixed,
        iconColor: colorScheme.onPrimaryFixed,
        title: l10n.subscriptionBenefitSmartImportTitle,
        description: l10n.subscriptionBenefitSmartImportDescription,
      ),
      _BenefitItemData(
        icon: Icons.insights,
        iconBackground: colorScheme.secondaryFixed,
        iconColor: colorScheme.onSecondaryFixed,
        title: l10n.subscriptionBenefitPerformanceTitle,
        description: l10n.subscriptionBenefitPerformanceDescription,
      ),
      _BenefitItemData(
        icon: Icons.account_balance_wallet,
        iconBackground: colorScheme.tertiaryFixed,
        iconColor: colorScheme.onTertiaryFixed,
        title: l10n.subscriptionBenefitFinanceTitle,
        description: l10n.subscriptionBenefitFinanceDescription,
      ),
    ];

    if (isTablet) {
      return IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: items.asMap().entries.map((entry) {
            final isLast = entry.key == items.length - 1;
            return _TabletBenefitCard(data: entry.value)
                .withPadding(EdgeInsets.only(right: isLast ? 0.0 : 16.0))
                .expanded();
          }).toList(),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.subscriptionBenefitsTitle,
          style: AppTextStyle.bold16.copyWith(color: colorScheme.onSurface),
        ).withPadding(const EdgeInsets.symmetric(horizontal: 4.0)),
        const SizedBox(height: 12.0),
        ...items.asMap().entries.map((entry) {
          final isLast = entry.key == items.length - 1;
          return _MobileBenefitCard(data: entry.value).withPadding(
            EdgeInsets.only(bottom: isLast ? 0.0 : 12.0),
          );
        }),
      ],
    );
  }
}

class _BenefitItemData {
  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final String title;
  final String description;

  const _BenefitItemData({
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    required this.title,
    required this.description,
  });
}

class _MobileBenefitCard extends StatelessWidget {
  final _BenefitItemData data;

  const _MobileBenefitCard({required this.data});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44.0,
            height: 44.0,
            decoration: BoxDecoration(
              color: data.iconBackground,
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: Icon(data.icon, size: 22.0, color: data.iconColor),
          ),
          const SizedBox(width: 14.0),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                data.title,
                style: AppTextStyle.bold14.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 4.0),
              Text(
                data.description,
                style: AppTextStyle.normal12.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ).expanded(),
        ],
      ),
    );
  }
}

class _TabletBenefitCard extends StatelessWidget {
  final _BenefitItemData data;

  const _TabletBenefitCard({required this.data});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(20.0),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44.0,
            height: 44.0,
            decoration: BoxDecoration(
              color: data.iconBackground,
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Icon(data.icon, size: 24.0, color: data.iconColor),
          ),
          const SizedBox(height: 12.0),
          Text(
            data.title,
            style: AppTextStyle.bold16.copyWith(color: colorScheme.onSurface),
          ),
          const SizedBox(height: 6.0),
          Text(
            data.description,
            style: AppTextStyle.normal14.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
