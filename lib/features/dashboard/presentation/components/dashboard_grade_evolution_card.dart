import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/core/utils/server_color_parser.dart';
import 'package:academic_life/features/dashboard/domain/entities/dashboard_summary_entity.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class DashboardGradeEvolutionCard extends StatelessWidget {
  final DashboardSummaryEntity? summary;
  final VoidCallback onViewAnalysis;

  const DashboardGradeEvolutionCard({
    super.key,
    required this.summary,
    required this.onViewAnalysis,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final points = summary?.gradeEvolutionPoints ?? const [];

    final subtitle =
        (summary?.gradeEvolutionSubtitle != null &&
            summary!.gradeEvolutionSubtitle!.isNotEmpty)
        ? summary!.gradeEvolutionSubtitle!
        : l10n.dashboardGradeEvolutionSubtitle;
    final avgLabel = summary?.gradeEvolutionAverageLabel;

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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.dashboardGradeEvolutionTitle,
                    style: AppTextStyle.bold16.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 2.0),
                  Text(
                    subtitle,
                    style: AppTextStyle.normal12.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ).expanded(),
              if (avgLabel != null && avgLabel.isNotEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10.0,
                    vertical: 5.0,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer.withValues(alpha: 0.45),
                    borderRadius: BorderRadius.circular(9999.0),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.analytics_outlined,
                        size: 14.0,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: 5.0),
                      Text(
                        avgLabel,
                        style: AppTextStyle.bold12.copyWith(
                          color: colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16.0),
          if (points.isEmpty)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 18.0,
                vertical: 26.0,
              ),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(14.0),
                border: Border.all(
                  color: colorScheme.outlineVariant.withValues(alpha: 0.45),
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.show_chart,
                    size: 32.0,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    l10n.dashboardGradeEvolutionEmptyTitle,
                    style: AppTextStyle.bold14.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4.0),
                  Text(
                    l10n.dashboardGradeEvolutionEmptySubtitle,
                    textAlign: TextAlign.center,
                    style: AppTextStyle.normal12.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            )
          else ...[
            SizedBox(
              height: 156.0,
              child: CustomPaint(
                painter: _GradeEvolutionPainter(
                  points: points,
                  lineColor:
                      parseServerHexColor(
                        summary?.gradeEvolutionLineColorHex,
                      ) ??
                      colorScheme.primary,
                  gridColor: colorScheme.outlineVariant.withValues(alpha: 0.45),
                  surfaceColor: colorScheme.surfaceContainerLowest,
                  minLineRatio: summary?.gradeEvolutionMinLineRatio,
                  minLineColor: colorScheme.outline.withValues(alpha: 0.7),
                ),
              ),
            ),
            const SizedBox(height: 8.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: points.map((p) {
                return Flexible(
                  child: Column(
                    children: [
                      if (p.valueLabel != null && p.valueLabel!.isNotEmpty)
                        Text(
                          p.valueLabel!,
                          style: AppTextStyle.bold12.copyWith(
                            fontSize: 10.5,
                            color:
                                parseServerHexColor(p.colorHex) ??
                                colorScheme.onSurface,
                          ),
                        ),
                      Text(
                        p.label,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.normal12.copyWith(
                          fontSize: 10.5,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 12.0),
            Divider(
              height: 1.0,
              color: colorScheme.outlineVariant.withValues(alpha: 0.45),
            ),
            const SizedBox(height: 10.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (summary?.gradeEvolutionLastGradeLabel != null &&
                        summary!.gradeEvolutionLastGradeLabel!.isNotEmpty)
                      Text(
                        summary!.gradeEvolutionLastGradeLabel!,
                        style: AppTextStyle.bold12.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                    if (summary?.gradeEvolutionLastGradeDateLabel != null &&
                        summary!.gradeEvolutionLastGradeDateLabel!.isNotEmpty)
                      Text(
                        summary!.gradeEvolutionLastGradeDateLabel!,
                        style: AppTextStyle.normal12.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    if (summary?.gradeEvolutionMinPassingLabel != null &&
                        summary!.gradeEvolutionMinPassingLabel!.isNotEmpty)
                      Text(
                        summary!.gradeEvolutionMinPassingLabel!,
                        style: AppTextStyle.normal12.copyWith(
                          color: colorScheme.outline,
                        ),
                      ),
                  ],
                ).expanded(),
                TextButton.icon(
                  onPressed: onViewAnalysis,
                  icon: const Icon(Icons.trending_flat, size: 16.0),
                  label: Text(
                    l10n.dashboardGradeEvolutionFullAnalysisAction,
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
}

class _GradeEvolutionPainter extends CustomPainter {
  final List<DashboardGradePointEntity> points;
  final Color lineColor;
  final Color gridColor;
  final Color surfaceColor;
  final double? minLineRatio;
  final Color minLineColor;

  const _GradeEvolutionPainter({
    required this.points,
    required this.lineColor,
    required this.gridColor,
    required this.surfaceColor,
    this.minLineRatio,
    required this.minLineColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const horizontalPadding = 16.0;
    const verticalPadding = 12.0;
    final chartWidth = size.width - horizontalPadding * 2;
    final chartHeight = size.height - verticalPadding * 2;
    if (chartWidth <= 0 || chartHeight <= 0) return;

    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1.0;

    for (final ratio in [0.0, 0.5, 1.0]) {
      final y = verticalPadding + chartHeight * (1.0 - ratio);
      canvas.drawLine(
        Offset(horizontalPadding, y),
        Offset(size.width - horizontalPadding, y),
        gridPaint,
      );
    }

    if (minLineRatio != null) {
      final clampedMin = minLineRatio!.clamp(0.0, 1.0);
      final minY = verticalPadding + chartHeight * (1.0 - clampedMin);
      final minPaint = Paint()
        ..color = minLineColor
        ..strokeWidth = 1.2;
      const dashWidth = 5.0;
      const dashSpace = 4.0;
      double startX = horizontalPadding;
      while (startX < size.width - horizontalPadding) {
        final endX = (startX + dashWidth).clamp(
          horizontalPadding,
          size.width - horizontalPadding,
        );
        canvas.drawLine(Offset(startX, minY), Offset(endX, minY), minPaint);
        startX += dashWidth + dashSpace;
      }
    }

    if (points.isEmpty) return;

    final offsets = <Offset>[];
    for (int i = 0; i < points.length; i++) {
      final x = points.length == 1
          ? size.width / 2
          : horizontalPadding + (chartWidth * i / (points.length - 1));
      final ratio = (points[i].normalizedRatio ?? 0.0).clamp(0.0, 1.0);
      final y = verticalPadding + chartHeight * (1.0 - ratio);
      offsets.add(Offset(x, y));
    }

    if (offsets.length > 1) {
      final path = Path()..moveTo(offsets.first.dx, offsets.first.dy);
      for (int i = 1; i < offsets.length; i++) {
        path.lineTo(offsets[i].dx, offsets[i].dy);
      }

      final fillPath = Path.from(path)
        ..lineTo(offsets.last.dx, verticalPadding + chartHeight)
        ..lineTo(offsets.first.dx, verticalPadding + chartHeight)
        ..close();

      final fillPaint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            lineColor.withValues(alpha: 0.2),
            lineColor.withValues(alpha: 0.0),
          ],
        ).createShader(
          Rect.fromLTWH(horizontalPadding, verticalPadding, chartWidth, chartHeight),
        );
      canvas.drawPath(fillPath, fillPaint);

      final linePaint = Paint()
        ..color = lineColor
        ..strokeWidth = 2.5
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      canvas.drawPath(path, linePaint);
    }

    for (int i = 0; i < offsets.length; i++) {
      final ptColor = parseServerHexColor(points[i].colorHex) ?? lineColor;
      canvas.drawCircle(
        offsets[i],
        5.0,
        Paint()..color = surfaceColor,
      );
      canvas.drawCircle(
        offsets[i],
        3.5,
        Paint()..color = ptColor,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _GradeEvolutionPainter oldDelegate) {
    return oldDelegate.points != points ||
        oldDelegate.lineColor != lineColor ||
        oldDelegate.minLineRatio != minLineRatio;
  }
}
