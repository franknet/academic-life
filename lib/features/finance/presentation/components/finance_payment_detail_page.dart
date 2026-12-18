import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/finance/presentation/bloc/finance/finance_bloc.dart';
import 'package:academic_life/features/finance/presentation/bloc/finance/finance_state.dart';
import 'package:academic_life/features/finance/presentation/components/finance_payment_form_dialog.dart';
import 'package:academic_life/features/finance/presentation/utils/server_color_parser.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FinancePaymentDetailPage extends StatelessWidget {
  final PaymentEntity initialPayment;
  final bool isTablet;

  const FinancePaymentDetailPage({
    super.key,
    required this.initialPayment,
    required this.isTablet,
  });

  static Future<void> show(
    BuildContext context, {
    required PaymentEntity payment,
    required bool isTablet,
  }) {
    final bloc = context.read<FinanceBloc>();

    if (isTablet) {
      return showDialog<void>(
        context: context,
        builder: (_) => BlocProvider.value(
          value: bloc,
          child: FinancePaymentDetailPage(
            initialPayment: payment,
            isTablet: true,
          ),
        ),
      );
    }

    return Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: bloc,
          child: FinancePaymentDetailPage(
            initialPayment: payment,
            isTablet: false,
          ),
        ),
      ),
    );
  }

  PaymentEntity? _resolveCurrentPayment(FinanceState state) {
    if (initialPayment.id == null) return initialPayment;
    for (final item in state.payments) {
      if (item.id == initialPayment.id) return item;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return BlocBuilder<FinanceBloc, FinanceState>(
      builder: (context, state) {
        final payment = _resolveCurrentPayment(state) ?? initialPayment;

        if (isTablet) {
          return Dialog(
            backgroundColor: colorScheme.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.0),
            ),
            clipBehavior: Clip.antiAlias,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640.0, maxHeight: 740.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24.0, 18.0, 16.0, 14.0),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.financeTitle.toUpperCase(),
                              style: AppTextStyle.bold12.copyWith(
                                fontSize: 11.0,
                                color: colorScheme.primary,
                              ),
                            ),
                            Text(
                              l10n.financeDetailTitle,
                              style: AppTextStyle.bold20.copyWith(
                                color: colorScheme.onSurface,
                              ),
                            ),
                          ],
                        ).expanded(),
                        OutlinedButton.icon(
                          onPressed: () => FinancePaymentFormDialog.show(
                            context,
                            initialPayment: payment,
                            isTablet: true,
                          ),
                          icon: const Icon(Icons.edit, size: 16.0),
                          label: Text(
                            l10n.financeEditAction,
                            style: AppTextStyle.bold12,
                          ),
                        ),
                        const SizedBox(width: 8.0),
                        IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ],
                    ),
                  ),
                  Divider(
                    height: 1.0,
                    color: colorScheme.outlineVariant.withValues(alpha: 0.5),
                  ),
                  Flexible(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(24.0),
                      child: _buildBody(context, payment),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return Scaffold(
          backgroundColor: colorScheme.surface,
          appBar: AppBar(
            backgroundColor: colorScheme.surfaceContainerLowest,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.financeTitle.toUpperCase(),
                  style: AppTextStyle.bold12.copyWith(
                    fontSize: 11.0,
                    color: colorScheme.primary,
                  ),
                ),
                Text(
                  l10n.financeDetailTitle,
                  style: AppTextStyle.bold16.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            actions: [
              TextButton.icon(
                onPressed: () => FinancePaymentFormDialog.show(
                  context,
                  initialPayment: payment,
                  isTablet: false,
                ),
                icon: const Icon(Icons.edit, size: 18.0),
                label: Text(
                  l10n.financeEditAction,
                  style: AppTextStyle.bold14,
                ),
              ).withPadding(const EdgeInsets.only(right: 8.0)),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: _buildBody(context, payment).safeArea(),
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, PaymentEntity payment) {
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

    final trendIcon = switch (payment.trendDirection) {
      'up' => Icons.arrow_upward,
      'down' => Icons.arrow_downward,
      _ => Icons.remove,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // 1. Payment Summary Hero Card
        Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(14.0),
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
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10.0,
                      vertical: 4.0,
                    ),
                    decoration: BoxDecoration(
                      color: typeBg,
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: Text(
                      typeText,
                      style: AppTextStyle.bold12.copyWith(color: typeFg),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12.0,
                      vertical: 4.0,
                    ),
                    decoration: BoxDecoration(
                      color: statusBg,
                      borderRadius: BorderRadius.circular(9999.0),
                    ),
                    child: Text(
                      statusText,
                      style: AppTextStyle.bold12.copyWith(color: statusFg),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16.0),
              Text(
                l10n.financeDetailDocValueLabel.toUpperCase(),
                style: AppTextStyle.bold12.copyWith(
                  fontSize: 11.0,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 4.0),
              Text(
                docValueText,
                style: AppTextStyle.bold24.copyWith(
                  fontSize: 32.0,
                  color: colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 6.0),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    size: 16.0,
                    color: colorScheme.primary,
                  ),
                  const SizedBox(width: 6.0),
                  Text(
                    l10n.financeDetailDueOn(dueDateText),
                    style: AppTextStyle.normal14.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              if (payment.validationError != null &&
                  payment.validationError!.isNotEmpty) ...[
                const SizedBox(height: 10.0),
                Container(
                  padding: const EdgeInsets.all(10.0),
                  decoration: BoxDecoration(
                    color: colorScheme.errorContainer,
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Text(
                    payment.validationError!,
                    style: AppTextStyle.bold12.copyWith(
                      color: colorScheme.onErrorContainer,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 16.0),
        // 2. Complete Payment Breakdown
        Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(14.0),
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
                    width: 36.0,
                    height: 36.0,
                    decoration: BoxDecoration(
                      color: colorScheme.primaryFixed.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Icon(
                      Icons.receipt_long,
                      size: 20.0,
                      color: colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 10.0),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.financeDetailSectionTitle,
                        style: AppTextStyle.bold14.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                      Text(
                        l10n.financeDetailSectionSubtitle,
                        style: AppTextStyle.normal12.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ).expanded(),
                ],
              ),
              const SizedBox(height: 12.0),
              _DetailRow(
                label: l10n.financeDetailSeq,
                value: payment.seq ?? '--',
                boldValue: true,
              ),
              _divider(colorScheme),
              _DetailRow(
                label: l10n.financeDetailInstallment,
                value: payment.installment ?? '--',
                boldValue: true,
              ),
              _divider(colorScheme),
              _DetailRow(
                label: l10n.financeDetailType,
                value: typeText,
              ),
              _divider(colorScheme),
              _DetailRow(
                label: l10n.financeDetailPlan,
                value: payment.paymentPlan ?? '--',
              ),
              _divider(colorScheme),
              _DetailRow(
                label: l10n.financeDetailDueDate,
                value: dueDateText,
              ),
              _divider(colorScheme),
              _DetailRow(
                label: l10n.financeDetailDocValueLabel,
                value: docValueText,
                boldValue: true,
              ),
              if (payment.trendLabel != null &&
                  payment.trendLabel!.isNotEmpty) ...[
                _divider(colorScheme),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l10n.financeDetailVariation,
                        style: AppTextStyle.normal12.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10.0,
                          vertical: 4.0,
                        ),
                        decoration: BoxDecoration(
                          color: trendBg,
                          borderRadius: BorderRadius.circular(9999.0),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(trendIcon, size: 14.0, color: trendFg),
                            const SizedBox(width: 4.0),
                            Text(
                              payment.trendLabel!,
                              style: AppTextStyle.bold12.copyWith(
                                color: trendFg,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              _divider(colorScheme),
              _DetailRow(
                label: l10n.financeDetailPaidDate,
                value: payment.formattedPaidDate ?? payment.paidDate ?? '--',
              ),
              _divider(colorScheme),
              _DetailRow(
                label: l10n.financeDetailPaidValue,
                value: payment.formattedPaidValue ?? payment.paidValue ?? '--',
              ),
              _divider(colorScheme),
              _DetailRow(
                label: l10n.financeDetailRefund,
                value: payment.refund ?? '--',
              ),
              _divider(colorScheme),
              _DetailRow(
                label: l10n.financeDetailNotes,
                value: payment.notes ?? statusText,
                boldValue: true,
              ),
              if (payment.additionalFields.isNotEmpty) ...[
                const SizedBox(height: 16.0),
                Text(
                  l10n.financeDetailAdditionalFields.toUpperCase(),
                  style: AppTextStyle.bold12.copyWith(
                    fontSize: 11.0,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 6.0),
                ...payment.additionalFields.asMap().entries.map((entry) {
                  final field = entry.value;
                  final isLast = entry.key == payment.additionalFields.length - 1;
                  return Column(
                    children: [
                      _DetailRow(
                        label: field.label,
                        value: field.value,
                        isLast: isLast,
                      ),
                      if (!isLast) _divider(colorScheme),
                    ],
                  );
                }),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _divider(ColorScheme colorScheme) {
    return Divider(
      height: 1.0,
      color: colorScheme.outlineVariant.withValues(alpha: 0.45),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final bool boldValue;
  final bool isLast;

  const _DetailRow({
    required this.label,
    required this.value,
    this.boldValue = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.only(top: 10.0, bottom: isLast ? 0.0 : 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyle.normal12.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(width: 16.0),
          Text(
            value,
            textAlign: TextAlign.right,
            style: (boldValue ? AppTextStyle.bold14 : AppTextStyle.normal14)
                .copyWith(color: colorScheme.onSurface),
          ).expanded(),
        ],
      ),
    );
  }
}
