import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/finance/domain/entities/finance_summary_entity.dart';
import 'package:academic_life/features/finance/presentation/utils/server_color_parser.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class FinanceKpiGrid extends StatelessWidget {
  final FinanceSummaryEntity? summary;
  final bool isTablet;

  const FinanceKpiGrid({
    super.key,
    required this.summary,
    required this.isTablet,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    final cards = [
      _KpiCardData(
        kpi: summary?.totalPaidKpi,
        fallbackIcon: Icons.payments,
        fallbackTitle: l10n.financeKpiTotalPaidTitle,
        fallbackValue: '--',
        fallbackSubtitle: l10n.financeKpiEmptySubtitle,
      ),
      _KpiCardData(
        kpi: summary?.totalOpenKpi,
        fallbackIcon: Icons.receipt_long,
        fallbackTitle: l10n.financeKpiTotalOpenTitle,
        fallbackValue: '--',
        fallbackSubtitle: l10n.financeKpiEmptyBillsSubtitle,
      ),
      _KpiCardData(
        kpi: summary?.nextDueKpi,
        fallbackIcon: Icons.event,
        fallbackTitle: l10n.financeKpiNextDueTitle,
        fallbackValue: '--',
        fallbackSubtitle: l10n.financeKpiEmptyDueSubtitle,
      ),
      _KpiCardData(
        kpi: summary?.billsProgressKpi,
        fallbackIcon: Icons.fact_check,
        fallbackTitle: l10n.financeKpiBillsTitle,
        fallbackValue: '--',
        fallbackSubtitle: null,
        showProgressBar: true,
      ),
    ];

    if (isTablet) {
      return IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: cards.asMap().entries.map((entry) {
            final isLast = entry.key == cards.length - 1;
            return _FinanceKpiCard(data: entry.value, isTablet: true)
                .withPadding(EdgeInsets.only(right: isLast ? 0.0 : 16.0))
                .expanded();
          }).toList(),
        ),
      );
    }

    return Column(
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _FinanceKpiCard(data: cards[0], isTablet: false).expanded(),
              const SizedBox(width: 8.0),
              _FinanceKpiCard(data: cards[1], isTablet: false).expanded(),
            ],
          ),
        ),
        const SizedBox(height: 8.0),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _FinanceKpiCard(data: cards[2], isTablet: false).expanded(),
              const SizedBox(width: 8.0),
              _FinanceKpiCard(data: cards[3], isTablet: false).expanded(),
            ],
          ),
        ),
      ],
    );
  }
}

class _KpiCardData {
  final FinanceKpiEntity? kpi;
  final IconData fallbackIcon;
  final String fallbackTitle;
  final String fallbackValue;
  final String? fallbackSubtitle;
  final bool showProgressBar;

  const _KpiCardData({
    required this.kpi,
    required this.fallbackIcon,
    required this.fallbackTitle,
    required this.fallbackValue,
    required this.fallbackSubtitle,
    this.showProgressBar = false,
  });
}

class _FinanceKpiCard extends StatelessWidget {
  final _KpiCardData data;
  final bool isTablet;

  const _FinanceKpiCard({required this.data, required this.isTablet});

  IconData _resolveIcon(String? key, IconData fallback) {
    return switch (key) {
      'payments' => Icons.payments,
      'receipt_long' => Icons.receipt_long,
      'event' => Icons.event,
      'fact_check' => Icons.fact_check,
      _ => fallback,
    };
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final kpi = data.kpi;

    final iconBg =
        parseServerHexColor(kpi?.iconBackgroundHex) ??
        colorScheme.surfaceContainer;
    final iconFg =
        parseServerHexColor(kpi?.iconColorHex) ?? colorScheme.onSurfaceVariant;
    final badgeBg =
        parseServerHexColor(kpi?.badgeBackgroundHex) ??
        colorScheme.surfaceContainer;
    final badgeFg =
        parseServerHexColor(kpi?.badgeColorHex) ?? colorScheme.onSurfaceVariant;
    final valueColor =
        parseServerHexColor(kpi?.valueColorHex) ?? colorScheme.onSurface;
    final progressColor =
        parseServerHexColor(kpi?.progressColorHex) ?? colorScheme.primary;

    final title = (kpi?.title != null && kpi!.title!.isNotEmpty)
        ? kpi.title!
        : data.fallbackTitle;
    final value = (kpi?.value != null && kpi!.value!.isNotEmpty)
        ? kpi.value!
        : data.fallbackValue;
    final subtitle = (kpi?.subtitle != null && kpi!.subtitle!.isNotEmpty)
        ? kpi.subtitle!
        : data.fallbackSubtitle;
    final badgeText = kpi?.badgeText;
    final ratio = (kpi?.progressRatio ?? 0.0).clamp(0.0, 1.0);

    return Container(
      padding: EdgeInsets.all(isTablet ? 20.0 : 14.0),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.6),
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
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: isTablet ? 40.0 : 32.0,
                height: isTablet ? 40.0 : 32.0,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Icon(
                  _resolveIcon(kpi?.iconKey, data.fallbackIcon),
                  size: isTablet ? 20.0 : 18.0,
                  color: iconFg,
                ),
              ),
              if (badgeText != null && badgeText.isNotEmpty) ...[
                const SizedBox(width: 8.0),
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8.0,
                      vertical: 3.0,
                    ),
                    decoration: BoxDecoration(
                      color: badgeBg,
                      borderRadius: BorderRadius.circular(9999.0),
                    ),
                    child: Text(
                      badgeText,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.bold12.copyWith(
                        fontSize: 11.0,
                        color: badgeFg,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12.0),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title.toUpperCase(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.bold12.copyWith(
                  fontSize: 11.0,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 4.0),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: (isTablet ? AppTextStyle.bold22 : AppTextStyle.bold16)
                    .copyWith(color: valueColor),
              ),
              if (data.showProgressBar) ...[
                const SizedBox(height: 8.0),
                ClipRRect(
                  borderRadius: BorderRadius.circular(9999.0),
                  child: LinearProgressIndicator(
                    value: ratio,
                    minHeight: isTablet ? 8.0 : 6.0,
                    backgroundColor: colorScheme.surfaceContainerHigh,
                    color: progressColor,
                  ),
                ),
              ] else if (subtitle != null && subtitle.isNotEmpty) ...[
                const SizedBox(height: 2.0),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.normal12.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
