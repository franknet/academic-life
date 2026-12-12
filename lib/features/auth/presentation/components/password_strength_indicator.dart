import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/auth/presentation/bloc/register/register_state.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class PasswordStrengthIndicator extends StatelessWidget {
  final PasswordStrength strength;

  const PasswordStrengthIndicator({super.key, required this.strength});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    final (label, activeBars, barColor) = switch (strength) {
      PasswordStrength.empty => (
        l10n.authPasswordStrengthEmpty,
        0,
        colorScheme.outlineVariant,
      ),
      PasswordStrength.weak => (l10n.authPasswordStrengthWeak, 1, colorScheme.error),
      PasswordStrength.medium => (
        l10n.authPasswordStrengthMedium,
        2,
        Colors.amber.shade700,
      ),
      PasswordStrength.strong => (
        l10n.authPasswordStrengthStrong,
        3,
        const Color(0xFF059669),
      ),
    };

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.35),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.authPasswordStrengthLabel,
                style: AppTextStyle.normal12.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              Text(
                label,
                style: AppTextStyle.bold12.copyWith(
                  color: strength == PasswordStrength.empty
                      ? colorScheme.outline
                      : barColor,
                  fontSize: 11,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: List.generate(3, (index) {
              final isActive = index < activeBars;
              return Container(
                    height: 6,
                    decoration: BoxDecoration(
                      color: isActive
                          ? barColor
                          : colorScheme.outlineVariant.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  )
                  .withPadding(EdgeInsets.only(right: index < 2 ? 6 : 0))
                  .expanded();
            }),
          ),
        ],
      ),
    );
  }
}
