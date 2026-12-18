import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/core/utils/server_color_parser.dart';
import 'package:academic_life/features/dashboard/domain/entities/dashboard_summary_entity.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class DashboardNextPaymentCard extends StatelessWidget {
  final DashboardNextPaymentEntity? nextPayment;
  final VoidCallback onViewFinance;

  const DashboardNextPaymentCard({
    super.key,
    required this.nextPayment,
    required this.onViewFinance,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final payment = nextPayment;

    if (payment == null) {
      return _buildEmptyCard(context, l10n);
    }

    final dueBadgeFg =
        parseServerHexColor(payment.dueBadgeColorHex) ?? colorScheme.onSurface;
    final dueBadgeBg =
        parseServerHexColor(payment.dueBadgeBackgroundHex) ??
        colorScheme.surfaceContainer;
    final savingsFg =
        parseServerHexColor(payment.savingsColorHex) ??
        colorScheme.onSurfaceVariant;
    final savingsBg =
        parseServerHexColor(payment.savingsBackgroundHex) ??
        colorScheme.surfaceContainerLow;

    return Container(
      padding: const EdgeInsets.all(18.0),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 38.0,
                height: 38.0,
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Icon(
                  Icons.account_balance_wallet_outlined,
                  size: 20.0,
                  color: colorScheme.primary,
                ),
              ),
              const SizedBox(width: 10.0),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.dashboardNextPaymentTitle.toUpperCase(),
                    style: AppTextStyle.bold12.copyWith(
                      fontSize: 11.0,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  if (payment.referenceLabel != null &&
                      payment.referenceLabel!.isNotEmpty)
                    Text(
                      payment.referenceLabel!,
                      style: AppTextStyle.normal12.copyWith(
                        color: colorScheme.outline,
                      ),
                    ),
                ],
              ).expanded(),
              if (payment.dueBadgeLabel != null &&
                  payment.dueBadgeLabel!.isNotEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10.0,
                    vertical: 4.0,
                  ),
                  decoration: BoxDecoration(
                    color: dueBadgeBg,
                    borderRadius: BorderRadius.circular(9999.0),
                  ),
                  child: Text(
                    payment.dueBadgeLabel!,
                    style: AppTextStyle.bold12.copyWith(
                      fontSize: 10.5,
                      color: dueBadgeFg,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16.0),
          Text(
            (payment.formattedValue != null &&
                    payment.formattedValue!.isNotEmpty)
                ? payment.formattedValue!
                : '--',
            style: AppTextStyle.bold24.copyWith(
              fontSize: 28.0,
              color: colorScheme.onSurface,
            ),
          ),
          if ((payment.dueDateLabel?.isNotEmpty ?? false) ||
              (payment.courseLabel?.isNotEmpty ?? false)) ...[
            const SizedBox(height: 6.0),
            Wrap(
              spacing: 12.0,
              runSpacing: 4.0,
              children: [
                if (payment.dueDateLabel != null &&
                    payment.dueDateLabel!.isNotEmpty)
                  Text(
                    payment.dueDateLabel!,
                    style: AppTextStyle.normal12.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                if (payment.courseLabel != null &&
                    payment.courseLabel!.isNotEmpty)
                  Text(
                    payment.courseLabel!,
                    style: AppTextStyle.normal12.copyWith(
                      color: colorScheme.outline,
                    ),
                  ),
              ],
            ),
          ],
          if ((payment.savingsMessage?.isNotEmpty ?? false) ||
              (payment.punctualityValueLabel?.isNotEmpty ?? false)) ...[
            const SizedBox(height: 12.0),
            Container(
              padding: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                color: savingsBg,
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.savings_outlined, size: 18.0, color: savingsFg),
                  const SizedBox(width: 8.0),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (payment.savingsMessage != null &&
                          payment.savingsMessage!.isNotEmpty)
                        Text(
                          payment.savingsMessage!,
                          style: AppTextStyle.normal12.copyWith(
                            color: savingsFg,
                          ),
                        ),
                      if (payment.punctualityValueLabel != null &&
                          payment.punctualityValueLabel!.isNotEmpty)
                        Text(
                          payment.punctualityValueLabel!,
                          style: AppTextStyle.bold12.copyWith(
                            color: savingsFg,
                          ),
                        ),
                    ],
                  ).expanded(),
                ],
              ),
            ),
          ],
          if (payment.paymentCode != null &&
              payment.paymentCode!.isNotEmpty) ...[
            const SizedBox(height: 14.0),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                minimumSize: const Size(0, 44.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
              onPressed: () async {
                await Clipboard.setData(
                  ClipboardData(text: payment.paymentCode!),
                );
                if (!context.mounted) return;
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text(l10n.dashboardPixBoletoCopiedFeedback),
                    ),
                  );
              },
              icon: const Icon(Icons.qr_code_2, size: 18.0),
              label: Text(
                l10n.dashboardCopyPixBoletoAction,
                style: AppTextStyle.bold12,
              ),
            ),
          ],
          const SizedBox(height: 10.0),
          InkWell(
            onTap: onViewFinance,
            borderRadius: BorderRadius.circular(8.0),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    l10n.dashboardViewFinanceHistoryAction,
                    style: AppTextStyle.bold12.copyWith(
                      color: colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 4.0),
                  Icon(
                    Icons.arrow_forward,
                    size: 14.0,
                    color: colorScheme.primary,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyCard(BuildContext context, AppLocalizations l10n) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(18.0),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.dashboardFinanceSummaryTitle,
                style: AppTextStyle.bold16.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 4.0,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainer,
                  borderRadius: BorderRadius.circular(9999.0),
                ),
                child: Text(
                  l10n.dashboardFinanceRegularBadge,
                  style: AppTextStyle.bold12.copyWith(
                    fontSize: 10.5,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14.0),
          Container(
            padding: const EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(14.0),
              border: Border.all(
                color: colorScheme.outlineVariant.withValues(alpha: 0.45),
              ),
            ),
            child: Column(
              children: [
                Container(
                  width: 44.0,
                  height: 44.0,
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainer,
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Icon(
                    Icons.account_balance_outlined,
                    size: 22.0,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 10.0),
                Text(
                  l10n.dashboardFinanceEmptyTitle,
                  textAlign: TextAlign.center,
                  style: AppTextStyle.bold14.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 4.0),
                Text(
                  l10n.dashboardFinanceEmptySubtitle,
                  textAlign: TextAlign.center,
                  style: AppTextStyle.normal12.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 14.0),
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  onPressed: onViewFinance,
                  icon: const Icon(Icons.add_card_outlined, size: 18.0),
                  label: Text(
                    l10n.dashboardRegisterPaymentAction,
                    style: AppTextStyle.bold12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
