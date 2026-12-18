import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/finance/presentation/utils/server_color_parser.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class FinancePaymentsTable extends StatelessWidget {
  final List<PaymentEntity> payments;
  final ValueChanged<PaymentEntity> onSelectPayment;

  const FinancePaymentsTable({
    super.key,
    required this.payments,
    required this.onSelectPayment,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: WidgetStatePropertyAll(colorScheme.surfaceContainerLow),
        dataRowMinHeight: 52.0,
        dataRowMaxHeight: 60.0,
        showCheckboxColumn: false,
        columns: [
          DataColumn(
            label: Text(
              l10n.financeColSeq.toUpperCase(),
              style: AppTextStyle.bold12.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              l10n.financeColInstallment.toUpperCase(),
              style: AppTextStyle.bold12.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              l10n.financeColType.toUpperCase(),
              style: AppTextStyle.bold12.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              l10n.financeColPlan.toUpperCase(),
              style: AppTextStyle.bold12.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              l10n.financeColDueDate.toUpperCase(),
              style: AppTextStyle.bold12.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          DataColumn(
            numeric: true,
            label: Text(
              l10n.financeColDocValue.toUpperCase(),
              style: AppTextStyle.bold12.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              l10n.financeColPaidDate.toUpperCase(),
              style: AppTextStyle.bold12.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          DataColumn(
            numeric: true,
            label: Text(
              l10n.financeColPaidValue.toUpperCase(),
              style: AppTextStyle.bold12.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              l10n.financeColStatus.toUpperCase(),
              style: AppTextStyle.bold12.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
        rows: payments.map((payment) {
          final typeBg =
              parseServerHexColor(payment.typeBackgroundHex) ??
              colorScheme.surfaceContainer;
          final typeFg =
              parseServerHexColor(payment.typeColorHex) ??
              colorScheme.onSurface;
          final statusBg =
              parseServerHexColor(payment.statusBackgroundHex) ??
              colorScheme.surfaceContainer;
          final statusFg =
              parseServerHexColor(payment.statusColorHex) ??
              colorScheme.onSurface;
          final trendBg =
              parseServerHexColor(payment.trendBackgroundHex) ??
              colorScheme.surfaceContainer;
          final trendFg =
              parseServerHexColor(payment.trendColorHex) ??
              colorScheme.onSurfaceVariant;
          final paidValueFg =
              parseServerHexColor(payment.paidValueColorHex) ??
              colorScheme.onSurface;

          final trendIcon = switch (payment.trendDirection) {
            'up' => Icons.arrow_upward,
            'down' => Icons.arrow_downward,
            _ => Icons.remove,
          };

          return DataRow(
            onSelectChanged: (_) => onSelectPayment(payment),
            cells: [
              DataCell(
                Text(
                  payment.seq ?? '--',
                  style: AppTextStyle.bold14.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
              DataCell(
                Text(
                  payment.installment ?? '--',
                  style: AppTextStyle.normal14.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              DataCell(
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
                    payment.type,
                    style: AppTextStyle.bold12.copyWith(color: typeFg),
                  ),
                ),
              ),
              DataCell(
                Text(
                  payment.paymentPlan ?? '--',
                  style: AppTextStyle.normal14.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              DataCell(
                Text(
                  payment.formattedDueDate ?? payment.dueDate,
                  style: AppTextStyle.normal14.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
              DataCell(
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      payment.formattedDocumentValue ?? payment.documentValue,
                      style: AppTextStyle.bold14.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                    if (payment.trendLabel != null &&
                        payment.trendLabel!.isNotEmpty) ...[
                      const SizedBox(width: 8.0),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8.0,
                          vertical: 2.0,
                        ),
                        decoration: BoxDecoration(
                          color: trendBg,
                          borderRadius: BorderRadius.circular(9999.0),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(trendIcon, size: 12.0, color: trendFg),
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
                ),
              ),
              DataCell(
                Text(
                  payment.formattedPaidDate ?? payment.paidDate ?? '--',
                  style: AppTextStyle.normal14.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              DataCell(
                Text(
                  payment.formattedPaidValue ?? payment.paidValue ?? '--',
                  style: AppTextStyle.bold14.copyWith(color: paidValueFg),
                ),
              ),
              DataCell(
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
                    payment.statusLabel ?? payment.status,
                    style: AppTextStyle.bold12.copyWith(color: statusFg),
                  ),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
