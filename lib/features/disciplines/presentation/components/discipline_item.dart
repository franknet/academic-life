import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/core/utils/server_color_parser.dart';
import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class DisciplineItem extends StatelessWidget {
  final DisciplineEntity discipline;
  final VoidCallback? onTap;

  const DisciplineItem({super.key, required this.discipline, this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasStatusBanner =
        (discipline.statusDescription?.isNotEmpty ?? false) ||
        (discipline.statusLabel?.isNotEmpty ?? false);

    return Card(
      elevation: 0.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
        side: BorderSide(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16.0),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              if (hasStatusBanner) ...[
                const SizedBox(height: 12.0),
                _buildStatusBanner(context),
              ],
              const SizedBox(height: 12.0),
              _buildGradesProgress(context),
              if (discipline.nextEvaluation != null &&
                  discipline.nextEvaluation!.isNotEmpty) ...[
                const SizedBox(height: 8.0),
                _buildNextEvaluation(context),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    final gradeColor =
        parseServerHexColor(discipline.gradeColorHex) ?? colorScheme.primary;
    final gradeText =
        (discipline.formattedGrade != null &&
            discipline.formattedGrade!.isNotEmpty)
        ? discipline.formattedGrade!
        : (discipline.currentGrade != null
              ? discipline.currentGrade.toString()
              : '--');
    final scaleLabel = discipline.gradeScaleLabel;

    final details = [
      if (discipline.code.isNotEmpty) discipline.code,
      if (discipline.workloadHours != null &&
          discipline.workloadHours!.isNotEmpty)
        discipline.workloadHours!,
      if (discipline.professor.isNotEmpty) discipline.professor,
    ].join(' • ');

    final attendanceText =
        (discipline.attendanceLabel != null &&
            discipline.attendanceLabel!.isNotEmpty)
        ? discipline.attendanceLabel!
        : (discipline.attendancePercentage != null
              ? l10n.disciplinesAttendanceLabel(
                  discipline.attendancePercentage!,
                )
              : null);
    final attendanceColor =
        parseServerHexColor(discipline.attendanceColorHex) ??
        colorScheme.outline;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              discipline.name,
              style: AppTextStyle.bold16.copyWith(color: colorScheme.onSurface),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            if (details.isNotEmpty) ...[
              const SizedBox(height: 3.0),
              Text(
                details,
                style: AppTextStyle.normal12.copyWith(
                  color: colorScheme.outline,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ).expanded(),
        const SizedBox(width: 12.0),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  gradeText,
                  style: AppTextStyle.bold20.copyWith(
                    color: gradeColor,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (scaleLabel != null && scaleLabel.isNotEmpty)
                  Text(
                    scaleLabel,
                    style: AppTextStyle.normal12.copyWith(
                      color: colorScheme.outline,
                    ),
                  ),
              ],
            ),
            if (attendanceText != null && attendanceText.isNotEmpty)
              Text(
                attendanceText,
                style: AppTextStyle.normal12.copyWith(
                  fontSize: 10.5,
                  color: attendanceColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatusBanner(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bgColor =
        parseServerHexColor(discipline.statusBackgroundHex) ??
        colorScheme.surfaceContainerLow;
    final borderColor =
        parseServerHexColor(discipline.statusBorderHex) ??
        colorScheme.outlineVariant.withValues(alpha: 0.5);
    final textColor =
        parseServerHexColor(discipline.statusColorHex) ?? colorScheme.onSurface;

    final icon = switch (discipline.statusIconKey) {
      'warning' || 'attention' => Icons.warning_amber_rounded,
      'verified' || 'approved' => Icons.verified,
      'sync' || 'in_progress' => Icons.sync,
      _ => Icons.info_outline,
    };

    final description =
        (discipline.statusDescription != null &&
            discipline.statusDescription!.isNotEmpty)
        ? discipline.statusDescription!
        : (discipline.statusLabel ?? '');

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, size: 16.0, color: textColor),
              const SizedBox(width: 6.0),
              Expanded(
                child: Text(
                  description,
                  style: AppTextStyle.normal12.copyWith(
                    color: textColor,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ).expanded(),
          Icon(
            Icons.chevron_right,
            size: 16.0,
            color: textColor.withValues(alpha: 0.7),
          ),
        ],
      ),
    );
  }

  Widget _buildGradesProgress(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    final gradeStrings = discipline.grades.isNotEmpty
        ? discipline.grades
              .map((g) {
                final gradeDisplay =
                    (g.formattedGrade != null && g.formattedGrade!.isNotEmpty)
                    ? g.formattedGrade!
                    : (g.grade.isNotEmpty
                          ? g.grade
                          : l10n.disciplinesGradePending);
                return '${g.label}: $gradeDisplay';
              })
              .join('   ')
        : l10n.disciplinesNoEvaluationsRegistered;

    final ratio = discipline.progressRatio?.clamp(0.0, 1.0);
    final barColor =
        parseServerHexColor(discipline.progressColorHex) ?? colorScheme.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          gradeStrings,
          style: AppTextStyle.normal12.copyWith(
            fontSize: 11.0,
            color: colorScheme.outline,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (ratio != null) ...[
          const SizedBox(height: 6.0),
          ClipRRect(
            borderRadius: BorderRadius.circular(4.0),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 6.0,
              backgroundColor: colorScheme.surfaceContainerHighest,
              color: barColor,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildNextEvaluation(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final evaluationColor =
        parseServerHexColor(discipline.nextEvaluationColorHex) ??
        colorScheme.outline;

    return Row(
      children: [
        Icon(Icons.event, size: 14.0, color: evaluationColor),
        const SizedBox(width: 4.0),
        Text(
          discipline.nextEvaluation!,
          style: AppTextStyle.normal12.copyWith(
            fontSize: 11.0,
            color: colorScheme.outline,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ).expanded(),
      ],
    );
  }
}
