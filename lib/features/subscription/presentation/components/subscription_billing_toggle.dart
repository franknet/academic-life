import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_billing_cycle.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class SubscriptionBillingToggle extends StatelessWidget {
  final SubscriptionBillingCycle selectedCycle;
  final int discountPercentage;
  final bool isTablet;
  final ValueChanged<SubscriptionBillingCycle> onChanged;

  const SubscriptionBillingToggle({
    super.key,
    required this.selectedCycle,
    required this.discountPercentage,
    required this.isTablet,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final isAnnual = selectedCycle == SubscriptionBillingCycle.annual;

    return Column(
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: isTablet ? 400.0 : 340.0),
          child: Container(
            padding: const EdgeInsets.all(4.0),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainer,
              borderRadius: BorderRadius.circular(9999.0),
            ),
            child: Row(
              children: [
                _CyclePillButton(
                  label: l10n.subscriptionBillingMonthly,
                  selected: !isAnnual,
                  onTap: () => onChanged(SubscriptionBillingCycle.monthly),
                ).expanded(),
                const SizedBox(width: 4.0),
                _CyclePillButton(
                  label: l10n.subscriptionBillingAnnual,
                  badgeText: isTablet
                      ? l10n.subscriptionAnnualSavingsBadge(discountPercentage)
                      : l10n.subscriptionAnnualDiscountBadge(
                          discountPercentage,
                        ),
                  selected: isAnnual,
                  onTap: () => onChanged(SubscriptionBillingCycle.annual),
                ).expanded(),
              ],
            ),
          ),
        ),
        if (!isTablet) ...[
          const SizedBox(height: 10.0),
          AnimatedOpacity(
            duration: const Duration(milliseconds: 200),
            opacity: isAnnual ? 1.0 : 0.6,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.savings, size: 16.0, color: colorScheme.tertiary),
                const SizedBox(width: 6.0),
                Flexible(
                  child: Text(
                    l10n.subscriptionAnnualSavingsNote(discountPercentage),
                    style: AppTextStyle.bold12.copyWith(
                      color: colorScheme.tertiary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _CyclePillButton extends StatelessWidget {
  final String label;
  final String? badgeText;
  final bool selected;
  final VoidCallback onTap;

  const _CyclePillButton({
    required this.label,
    this.badgeText,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      color: selected ? colorScheme.surfaceContainerLowest : Colors.transparent,
      borderRadius: BorderRadius.circular(9999.0),
      elevation: selected ? 1.0 : 0.0,
      shadowColor: Colors.black.withValues(alpha: 0.08),
      child: InkWell(
        borderRadius: BorderRadius.circular(9999.0),
        onTap: onTap,
        child: SizedBox(
          height: 40.0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.bold14.copyWith(
                    color: selected
                        ? colorScheme.primary
                        : colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              if (badgeText != null) ...[
                const SizedBox(width: 6.0),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8.0,
                    vertical: 2.0,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.tertiaryFixed,
                    borderRadius: BorderRadius.circular(9999.0),
                  ),
                  child: Text(
                    badgeText!,
                    style: AppTextStyle.bold12.copyWith(
                      color: colorScheme.onTertiaryFixed,
                    ),
                  ),
                ),
              ],
            ],
          ).withPadding(const EdgeInsets.symmetric(horizontal: 8.0)),
        ),
      ),
    );
  }
}
