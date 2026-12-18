import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/finance/presentation/utils/server_color_parser.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class FinancePaymentCard extends StatelessWidget {
  final PaymentEntity payment;
  final VoidCallback onTap;

  const FinancePaymentCard({
    super.key,
    required this.payment,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    final typeBg =
        parseServerHexColor(payment.typeBackgroundHex) ??
        colorScheme.surfaceContainer;
    final typeFg =
        parseServerHexColor(payment.typeColorHex) ?? colorScheme.onSurface;
    final statusBg =
        parseServerHexColor(payment.statusBackgroundHex) ??
        colorScheme.surfaceContainer;
    final statusFg =
        parseServerHexColor(payment.statusColorHex) ?? colorScheme.onSurface;
    final trendBg =
        parseServerHexColor(payment.trendBackgroundHex) ??
        colorScheme.surfaceContainer;
    final trendFg =
        parseServerHexColor(payment.trendColorHex) ??
        colorScheme.onSurfaceVariant;

    final typeText =
        (payment.typeLabel != null && payment.typeLabel!.isNotEmpty)
        ? payment.typeLabel!
        : payment.type;
    final statusText =
        (payment.statusLabel != null && payment.statusLabel!.isNotEmpty)
        ? payment.statusLabel!
        : payment.status;
    final docValueText =
        (payment.formattedDocumentValue != null &&
            payment.formattedDocumentValue!.isNotEmpty)
        ? payment.formattedDocumentValue!
        : payment.documentValue;
    final dueDateText =
        (payment.formattedDueDate != null &&
            payment.formattedDueDate!.isNotEmpty)
        ? payment.formattedDueDate!
        : payment.dueDate;
    final paidInfoText =
        (payment.paymentInfoLabel != null &&
            payment.paymentInfoLabel!.isNotEmpty)
        ? payment.paymentInfoLabel!
        : (payment.formattedPaidDate ?? payment.paidDate ?? '--');

    final trendIcon = switch (payment.trendDirection) {
      'up' => Icons.arrow_upward,
      'down' => Icons.arrow_downward,
      _ => Icons.remove,
    };

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: colorScheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14.0),
        side: BorderSide(
          color: colorScheme.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14.0),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8.0,
                          vertical: 3.0,
                        ),
                        decoration: BoxDecoration(
                          color: typeBg,
                          borderRadius: BorderRadius.circular(6.0),
                        ),
                        child: Text(
                          typeText,
                          style: AppTextStyle.bold12.copyWith(
                            fontSize: 11.0,
                            color: typeFg,
                          ),
                        ),
                      ),
                      if (payment.installment != null &&
                          payment.installment!.isNotEmpty) ...[
                        const SizedBox(width: 8.0),
                        Flexible(
                          child: Text(
                            payment.installment!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyle.normal12.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ).expanded(),
                  const SizedBox(width: 8.0),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10.0,
                      vertical: 3.0,
                    ),
                    decoration: BoxDecoration(
                      color: statusBg,
                      borderRadius: BorderRadius.circular(9999.0),
                    ),
                    child: Text(
                      statusText,
                      style: AppTextStyle.bold12.copyWith(
                        fontSize: 11.0,
                        color: statusFg,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        docValueText,
                        style: AppTextStyle.bold18.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                      if (payment.trendLabel != null &&
                          payment.trendLabel!.isNotEmpty) ...[
                        const SizedBox(width: 8.0),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8.0,
                            vertical: 3.0,
                          ),
                          decoration: BoxDecoration(
                            color: trendBg,
                            borderRadius: BorderRadius.circular(9999.0),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(trendIcon, size: 13.0, color: trendFg),
                              const SizedBox(width: 3.0),
                              Text(
                                payment.trendLabel!,
                                style: AppTextStyle.bold12.copyWith(
                                  fontSize: 11.0,
                                  color: trendFg,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ).expanded(),
                  const SizedBox(width: 8.0),
                  Text(
                    l10n.financeDuePrefix(dueDateText),
                    style: AppTextStyle.normal12.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              if (payment.validationError != null &&
                  payment.validationError!.isNotEmpty) ...[
                const SizedBox(height: 8.0),
                Text(
                  payment.validationError!,
                  style: AppTextStyle.bold12.copyWith(
                    color: colorScheme.error,
                  ),
                ),
              ],
              const SizedBox(height: 10.0),
              Divider(
                height: 1.0,
                color: colorScheme.outlineVariant.withValues(alpha: 0.35),
              ),
              const SizedBox(height: 8.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.financeSeqPlanFormat(
                      payment.seq ?? '--',
                      payment.paymentPlan ?? '--',
                    ),
                    style: AppTextStyle.normal12.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(width: 8.0),
                  Flexible(
                    child: Text(
                      paidInfoText,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.normal12.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
