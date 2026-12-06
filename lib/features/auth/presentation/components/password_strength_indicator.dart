import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/auth/presentation/bloc/register/register_state.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class PasswordStrengthIndicator extends StatelessWidget {
  final PasswordStrength strength;

  const PasswordStrengthIndicator({super.key, required this.strength});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final (label, activeBars, barColor) = switch (strength) {
      PasswordStrength.empty => (
        'Digite uma senha',
        0,
        colorScheme.outlineVariant,
      ),
      PasswordStrength.weak => ('Fraca', 1, colorScheme.error),
      PasswordStrength.medium => ('Média', 2, Colors.amber.shade700),
      PasswordStrength.strong => ('Recomendada', 3, const Color(0xFF059669)),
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
                'Força da Credencial',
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
