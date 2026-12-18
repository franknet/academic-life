import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/core/utils/server_color_parser.dart';
import 'package:academic_life/features/dashboard/domain/entities/dashboard_summary_entity.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class DashboardPerformanceSection extends StatelessWidget {
  final DashboardSummaryEntity? summary;
  final bool isEmpty;
  final bool isTablet;
  final VoidCallback onViewDisciplines;
  final VoidCallback onImportPortal;

  const DashboardPerformanceSection({
    super.key,
    required this.summary,
    required this.isEmpty,
    required this.isTablet,
    required this.onViewDisciplines,
    required this.onImportPortal,
  });

  @override
  Widget build(BuildContext context) {
    final heroCard = _buildHeroCard(context);
    final disciplinesCard = _buildDisciplinesCard(context);
    final approvalCard = _buildApprovalCard(context);

    if (isTablet) {
      return IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            heroCard.expanded(flex: 6),
            const SizedBox(width: 14.0),
            disciplinesCard.expanded(flex: 3),
            const SizedBox(width: 14.0),
            approvalCard.expanded(flex: 3),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        heroCard,
        const SizedBox(height: 12.0),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              disciplinesCard.expanded(),
              const SizedBox(width: 12.0),
              approvalCard.expanded(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHeroCard(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    final badgeLabel =
        (!isEmpty &&
            summary?.performanceBadgeLabel != null &&
            summary!.performanceBadgeLabel!.isNotEmpty)
        ? summary!.performanceBadgeLabel!
        : (isEmpty ? l10n.dashboardNoDataBadge : null);
    final badgeFg =
        parseServerHexColor(summary?.performanceBadgeColorHex) ??
        colorScheme.onSurfaceVariant;
    final badgeBg =
        parseServerHexColor(summary?.performanceBadgeBackgroundHex) ??
        colorScheme.surfaceContainer;

    final averageValue =
        (!isEmpty &&
            summary?.averageLabel != null &&
            summary!.averageLabel!.isNotEmpty)
        ? summary!.averageLabel!
        : '--';
    final scaleLabel = summary?.averageScaleLabel;

    final trendLabel = summary?.trendLabel;
    final trendFg =
        parseServerHexColor(summary?.trendColorHex) ?? colorScheme.onSurface;
    final trendBg =
        parseServerHexColor(summary?.trendBackgroundHex) ??
        colorScheme.surfaceContainer;

    final progressRatio = isEmpty
        ? 0.0
        : (summary?.progressRatio ?? 0.0).clamp(0.0, 1.0);
    final progressLabel = isEmpty ? '0%' : (summary?.progressLabel ?? '--');
    final progressColor = isEmpty
        ? colorScheme.outlineVariant
        : (parseServerHexColor(summary?.progressColorHex) ??
              colorScheme.primary);

    final insightText =
        (!isEmpty &&
            summary?.insightMessage != null &&
            summary!.insightMessage!.isNotEmpty)
        ? summary!.insightMessage!
        : (isEmpty ? l10n.dashboardEmptyPerformanceSubtitle : null);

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
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.dashboardWeightedAverageTitle.toUpperCase(),
                        style: AppTextStyle.bold12.copyWith(
                          fontSize: 11.0,
                          color: colorScheme.onSurfaceVariant,
                          letterSpacing: 0.4,
                        ),
                      ),
                      const SizedBox(height: 2.0),
                      Text(
                        l10n.dashboardWeightedAverageSubtitle,
                        style: AppTextStyle.normal12.copyWith(
                          color: colorScheme.outline,
                        ),
                      ),
                    ],
                  ).expanded(),
                  if (badgeLabel != null) ...[
                    const SizedBox(width: 8.0),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10.0,
                        vertical: 4.0,
                      ),
                      decoration: BoxDecoration(
                        color: badgeBg,
                        borderRadius: BorderRadius.circular(9999.0),
                      ),
                      child: Text(
                        badgeLabel,
                        style: AppTextStyle.bold12.copyWith(
                          fontSize: 11.0,
                          color: badgeFg,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 14.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            averageValue,
                            style: AppTextStyle.bold24.copyWith(
                              fontSize: 32.0,
                              color: colorScheme.onSurface,
                            ),
                          ),
                          if (scaleLabel != null && scaleLabel.isNotEmpty) ...[
                            const SizedBox(width: 4.0),
                            Text(
                              scaleLabel,
                              style: AppTextStyle.normal14.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 6.0),
                      if (!isEmpty &&
                          trendLabel != null &&
                          trendLabel.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8.0,
                            vertical: 4.0,
                          ),
                          decoration: BoxDecoration(
                            color: trendBg,
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.trending_up,
                                size: 15.0,
                                color: trendFg,
                              ),
                              const SizedBox(width: 4.0),
                              Flexible(
                                child: Text(
                                  trendLabel,
                                  style: AppTextStyle.bold12.copyWith(
                                    color: trendFg,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        )
                      else if (isEmpty)
                        Text(
                          l10n.dashboardNoConsolidatedData,
                          style: AppTextStyle.normal12.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ).expanded(),
                  const SizedBox(width: 12.0),
                  SizedBox(
                    width: 58.0,
                    height: 58.0,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        CircularProgressIndicator(
                          value: progressRatio,
                          strokeWidth: 5.0,
                          backgroundColor: colorScheme.surfaceContainerHighest,
                          color: progressColor,
                        ),
                        Text(
                          progressLabel,
                          style: AppTextStyle.bold14.copyWith(
                            color: colorScheme.onSurface,
                          ),
                        ).centered(),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          if (insightText != null) ...[
            const SizedBox(height: 14.0),
            Container(
              padding: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(12.0),
                border: Border.all(
                  color: colorScheme.outlineVariant.withValues(alpha: 0.45),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.lightbulb_outline,
                    size: 18.0,
                    color: colorScheme.primary,
                  ),
                  const SizedBox(width: 8.0),
                  Text(
                    isEmpty
                        ? insightText
                        : '${l10n.dashboardInsightPrefix}: $insightText',
                    style: AppTextStyle.normal12.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      height: 1.35,
                    ),
                  ).expanded(),
                ],
              ),
            ),
          ],
          if (isEmpty) ...[
            const SizedBox(height: 14.0),
            Wrap(
              spacing: 10.0,
              runSpacing: 8.0,
              children: [
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  onPressed: onImportPortal,
                  icon: const Icon(Icons.cloud_sync, size: 18.0),
                  label: Text(
                    l10n.dashboardImportPortalAction,
                    style: AppTextStyle.bold12,
                  ),
                ),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  onPressed: onViewDisciplines,
                  icon: const Icon(Icons.add, size: 18.0),
                  label: Text(
                    l10n.dashboardAddDisciplineAction,
                    style: AppTextStyle.bold12,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDisciplinesCard(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    final badge = summary?.activeDisciplinesBadge;
    final badgeFg =
        parseServerHexColor(summary?.activeDisciplinesBadgeColorHex) ??
        colorScheme.onSurfaceVariant;
    final badgeBg =
        parseServerHexColor(summary?.activeDisciplinesBadgeBackgroundHex) ??
        colorScheme.surfaceContainer;

    final value =
        (!isEmpty &&
            summary?.activeDisciplinesValue != null &&
            summary!.activeDisciplinesValue!.isNotEmpty)
        ? summary!.activeDisciplinesValue!
        : l10n.dashboardActiveDisciplinesEmptyValue;
    final subtitle =
        (!isEmpty &&
            summary?.activeDisciplinesSubtitle != null &&
            summary!.activeDisciplinesSubtitle!.isNotEmpty)
        ? summary!.activeDisciplinesSubtitle!
        : (isEmpty ? l10n.dashboardActiveDisciplinesEmptySubtitle : '');

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 36.0,
                    height: 36.0,
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Icon(
                      Icons.menu_book_outlined,
                      size: 18.0,
                      color: colorScheme.primary,
                    ),
                  ),
                  if (badge != null && badge.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8.0,
                        vertical: 3.0,
                      ),
                      decoration: BoxDecoration(
                        color: badgeBg,
                        borderRadius: BorderRadius.circular(9999.0),
                      ),
                      child: Text(
                        badge,
                        style: AppTextStyle.bold12.copyWith(
                          fontSize: 10.5,
                          color: badgeFg,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12.0),
              Text(
                l10n.dashboardActiveDisciplinesTitle.toUpperCase(),
                style: AppTextStyle.bold12.copyWith(
                  fontSize: 10.5,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 4.0),
              Text(
                value,
                style: AppTextStyle.bold18.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              if (subtitle.isNotEmpty) ...[
                const SizedBox(height: 2.0),
                Text(
                  subtitle,
                  style: AppTextStyle.normal12.copyWith(
                    color: colorScheme.outline,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12.0),
          InkWell(
            onTap: onViewDisciplines,
            borderRadius: BorderRadius.circular(8.0),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      l10n.dashboardViewDisciplinesAction,
                      style: AppTextStyle.bold12.copyWith(
                        color: colorScheme.primary,
                      ),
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

  Widget _buildApprovalCard(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    final badge = summary?.approvalRateBadge;
    final badgeFg =
        parseServerHexColor(summary?.approvalRateBadgeColorHex) ??
        colorScheme.onSurfaceVariant;
    final badgeBg =
        parseServerHexColor(summary?.approvalRateBadgeBackgroundHex) ??
        colorScheme.surfaceContainer;

    final value =
        (!isEmpty &&
            summary?.approvalRateValue != null &&
            summary!.approvalRateValue!.isNotEmpty)
        ? summary!.approvalRateValue!
        : '--%';
    final subtitle =
        (!isEmpty &&
            summary?.approvalRateSubtitle != null &&
            summary!.approvalRateSubtitle!.isNotEmpty)
        ? summary!.approvalRateSubtitle!
        : (isEmpty ? l10n.dashboardApprovalRateEmptySubtitle : '');
    final subtitleColor =
        parseServerHexColor(summary?.approvalRateSubtitleColorHex) ??
        colorScheme.onSurfaceVariant;

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 36.0,
                    height: 36.0,
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Icon(
                      Icons.verified_outlined,
                      size: 18.0,
                      color: colorScheme.primary,
                    ),
                  ),
                  if (badge != null && badge.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8.0,
                        vertical: 3.0,
                      ),
                      decoration: BoxDecoration(
                        color: badgeBg,
                        borderRadius: BorderRadius.circular(9999.0),
                      ),
                      child: Text(
                        badge,
                        style: AppTextStyle.bold12.copyWith(
                          fontSize: 10.5,
                          color: badgeFg,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12.0),
              Text(
                l10n.dashboardApprovalRateTitle.toUpperCase(),
                style: AppTextStyle.bold12.copyWith(
                  fontSize: 10.5,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 4.0),
              Text(
                value,
                style: AppTextStyle.bold18.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
            ],
          ),
          if (subtitle.isNotEmpty) ...[
            const SizedBox(height: 12.0),
            Text(
              subtitle,
              style: AppTextStyle.bold12.copyWith(color: subtitleColor),
            ),
          ],
        ],
      ),
    );
  }
}
