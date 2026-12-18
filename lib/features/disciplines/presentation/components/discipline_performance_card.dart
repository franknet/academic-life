import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/core/utils/server_color_parser.dart';
import 'package:academic_life/features/disciplines/domain/entities/disciplines_summary_entity.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class DisciplinePerformanceCard extends StatelessWidget {
  final DisciplinesSummaryEntity? summary;
  final bool isEmpty;

  const DisciplinePerformanceCard({
    super.key,
    required this.summary,
    this.isEmpty = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 600;

        return Card(
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
            side: BorderSide(
              color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: isWide
                ? _buildTabletLayout(context)
                : _buildMobileLayout(context),
          ),
        );
      },
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeroTop(context),
        const SizedBox(height: 16.0),
        _buildSubMetrics(context),
      ],
    );
  }

  Widget _buildTabletLayout(BuildContext context) {
    return Row(
      children: [
        _buildHeroTop(context).expanded(flex: 5),
        Container(
          height: 100,
          width: 1,
          color: Theme.of(context).colorScheme.outlineVariant
              .withValues(alpha: 0.5),
          margin: const EdgeInsets.symmetric(horizontal: 24.0),
        ),
        _buildSubMetrics(context).expanded(flex: 6),
      ],
    );
  }

  Widget _buildHeroTop(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    final averageValue =
        (!isEmpty &&
            summary?.averageLabel != null &&
            summary!.averageLabel!.isNotEmpty)
        ? summary!.averageLabel!
        : '--';
    final scaleLabel = summary?.averageScaleLabel;
    final trendLabel = summary?.trendLabel;
    final trendBg =
        parseServerHexColor(summary?.trendBackgroundHex) ??
        colorScheme.surfaceContainer;
    final trendFg =
        parseServerHexColor(summary?.trendColorHex) ?? colorScheme.onSurface;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.disciplinesPerformanceAverageTitle,
              style: AppTextStyle.bold12.copyWith(
                color: colorScheme.outline,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 4.0),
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
                      color: colorScheme.outline,
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 6.0),
            if (!isEmpty && trendLabel != null && trendLabel.isNotEmpty)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8.0,
                  vertical: 4.0,
                ),
                decoration: BoxDecoration(
                  color: trendBg,
                  borderRadius: BorderRadius.circular(6.0),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.trending_up, size: 16.0, color: trendFg),
                    const SizedBox(width: 4.0),
                    Flexible(
                      child: Text(
                        trendLabel,
                        style: AppTextStyle.bold12.copyWith(color: trendFg),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              )
            else if (isEmpty)
              Text(
                l10n.disciplinesPerformanceNoRecords,
                style: AppTextStyle.normal12.copyWith(
                  color: colorScheme.outline,
                ),
              ),
          ],
        ).expanded(),
        _buildCircularIndicator(context),
      ],
    );
  }

  Widget _buildCircularIndicator(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final ratio = isEmpty
        ? 0.0
        : (summary?.progressRatio ?? 0.0).clamp(0.0, 1.0);
    final label = isEmpty ? '0%' : (summary?.progressLabel ?? '--');
    final progressColor = isEmpty
        ? colorScheme.outline
        : (parseServerHexColor(summary?.progressColorHex) ??
              colorScheme.primary);

    return SizedBox(
      width: 50.0,
      height: 50.0,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CircularProgressIndicator(
            value: ratio,
            strokeWidth: 4.0,
            backgroundColor: colorScheme.surfaceContainerHighest,
            color: progressColor,
          ),
          Text(
            label,
            style: AppTextStyle.bold14.copyWith(color: colorScheme.onSurface),
          ).centered(),
        ],
      ),
    );
  }

  Widget _buildSubMetrics(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    final activeValue =
        (!isEmpty &&
            summary?.activeDisciplinesValue != null &&
            summary!.activeDisciplinesValue!.isNotEmpty)
        ? summary!.activeDisciplinesValue!
        : '--';
    final activeSubtitle =
        (!isEmpty &&
            summary?.activeDisciplinesSubtitle != null &&
            summary!.activeDisciplinesSubtitle!.isNotEmpty)
        ? summary!.activeDisciplinesSubtitle!
        : (isEmpty ? l10n.disciplinesPerformanceActiveEmpty : '');
    final activeSubtitleColor = isEmpty
        ? colorScheme.outline
        : (parseServerHexColor(summary?.activeDisciplinesSubtitleColorHex) ??
              colorScheme.onSurfaceVariant);

    final approvalsValue =
        (!isEmpty &&
            summary?.approvalsValue != null &&
            summary!.approvalsValue!.isNotEmpty)
        ? summary!.approvalsValue!
        : '--';
    final approvalsSubtitle =
        (!isEmpty &&
            summary?.approvalsSubtitle != null &&
            summary!.approvalsSubtitle!.isNotEmpty)
        ? summary!.approvalsSubtitle!
        : (isEmpty ? l10n.disciplinesPerformanceApprovalsEmpty : '');
    final approvalsSubtitleColor = isEmpty
        ? colorScheme.outline
        : (parseServerHexColor(summary?.approvalsSubtitleColorHex) ??
              colorScheme.onSurfaceVariant);
    final approvalsIconColor =
        parseServerHexColor(summary?.approvalsIconColorHex) ??
        colorScheme.primary;

    return Row(
      children: [
        _buildMetricBox(
          context,
          title: l10n.disciplinesPerformanceActiveTitle,
          value: activeValue,
          subtitle: activeSubtitle,
          subtitleColor: activeSubtitleColor,
          icon: Icons.auto_stories,
          iconColor: colorScheme.primary,
        ).expanded(),
        const SizedBox(width: 12.0),
        _buildMetricBox(
          context,
          title: l10n.disciplinesPerformanceApprovalsTitle,
          value: approvalsValue,
          subtitle: approvalsSubtitle,
          subtitleColor: approvalsSubtitleColor,
          icon: Icons.verified,
          iconColor: approvalsIconColor,
        ).expanded(),
      ],
    );
  }

  Widget _buildMetricBox(
    BuildContext context, {
    required String title,
    required String value,
    required String subtitle,
    required Color subtitleColor,
    required IconData icon,
    required Color iconColor,
  }) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: AppTextStyle.bold12.copyWith(
                    fontSize: 10.0,
                    color: theme.colorScheme.outline,
                    letterSpacing: 0.4,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 4.0),
              Icon(icon, size: 18.0, color: iconColor),
            ],
          ),
          const SizedBox(height: 6.0),
          Text(
            value,
            style: AppTextStyle.bold16.copyWith(
              color: theme.colorScheme.onSurface,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (subtitle.isNotEmpty) ...[
            const SizedBox(height: 2.0),
            Text(
              subtitle,
              style: AppTextStyle.normal12.copyWith(
                fontSize: 11.0,
                color: subtitleColor,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ],
      ),
    );
  }
}
