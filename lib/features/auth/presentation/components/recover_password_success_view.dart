import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class RecoverPasswordSuccessView extends StatelessWidget {
  final String sentTarget;
  final VoidCallback onReset;
  final VoidCallback onBackToLogin;

  const RecoverPasswordSuccessView({
    super.key,
    required this.sentTarget,
    required this.onReset,
    required this.onBackToLogin,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: colorScheme.tertiaryContainer.withValues(alpha: 0.18),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.mark_email_read_outlined,
            size: 32,
            color: colorScheme.tertiary,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Instruções Enviadas!',
          style: AppTextStyle.bold20.copyWith(color: colorScheme.onSurface),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 6),
        Text.rich(
          TextSpan(
            text:
                'Verifique a caixa de entrada do seu e-mail institucional associado a ',
            style: AppTextStyle.normal14.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
            children: [
              TextSpan(
                text: sentTarget,
                style: AppTextStyle.bold14.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              const TextSpan(text: '.'),
            ],
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.timer_outlined,
                    size: 18,
                    color: colorScheme.tertiary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Link válido por 30 minutos',
                    style: AppTextStyle.bold12.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'Não se esqueça de conferir sua pasta de spam ou promoções caso não receba em até 2 minutos.',
                style: AppTextStyle.normal12.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          height: 44,
          child: FilledButton.tonal(
            onPressed: onReset,
            style: FilledButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              'Enviar novamente ou corrigir RA',
              style: AppTextStyle.bold12,
            ),
          ),
        ),
        const SizedBox(height: 12),
        TextButton.icon(
          onPressed: onBackToLogin,
          icon: const Icon(Icons.arrow_back, size: 18),
          label: Text(
            'Voltar para o login',
            style: AppTextStyle.bold12.copyWith(color: colorScheme.primary),
          ),
        ).centered(),
      ],
    );
  }
}
