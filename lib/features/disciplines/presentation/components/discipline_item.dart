import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class DisciplineItem extends StatelessWidget {
  final DisciplineEntity discipline;
  final VoidCallback? onTap;

  const DisciplineItem({
    super.key,
    required this.discipline,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
              const SizedBox(height: 12.0),
              _buildStatusBanner(context),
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
    final theme = Theme.of(context);

    final gradeColor = switch (discipline.status) {
      DisciplineStatus.attention => const Color(0xFFD97706),
      DisciplineStatus.approved => const Color(0xFF059669),
      DisciplineStatus.inProgress => theme.colorScheme.primary,
    };

    final gradeText = discipline.currentGrade != null
        ? discipline.currentGrade!.toStringAsFixed(1)
        : '--';

    final details = [
      discipline.code,
      if (discipline.workloadHours != null) discipline.workloadHours,
      if (discipline.professor.isNotEmpty) discipline.professor,
    ].join(' • ');

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              discipline.name,
              style: AppTextStyle.bold16.copyWith(
                color: theme.colorScheme.onSurface,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 3.0),
            Text(
              details,
              style: AppTextStyle.normal12.copyWith(
                color: theme.colorScheme.outline,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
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
                Text(
                  '/10',
                  style: AppTextStyle.normal12.copyWith(
                    color: theme.colorScheme.outline,
                  ),
                ),
              ],
            ),
            if (discipline.attendancePercentage != null)
              Text(
                'Presença: ${discipline.attendancePercentage}%',
                style: AppTextStyle.normal12.copyWith(
                  fontSize: 10.5,
                  color: discipline.attendancePercentage! < 75
                      ? theme.colorScheme.error
                      : (discipline.status == DisciplineStatus.approved
                          ? const Color(0xFF059669)
                          : theme.colorScheme.outline),
                  fontWeight: FontWeight.w500,
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatusBanner(BuildContext context) {
    final (bgColor, borderColor, textColor, icon) = switch (discipline.status) {
      DisciplineStatus.attention => (
          const Color(0xFFFEF3C7),
          const Color(0xFFFDE68A),
          const Color(0xFFB45309),
          Icons.warning_amber_rounded,
        ),
      DisciplineStatus.approved => (
          const Color(0xFFECFDF5),
          const Color(0xFFA7F3D0),
          const Color(0xFF047857),
          Icons.verified,
        ),
      DisciplineStatus.inProgress => (
          const Color(0xFFEEF2FF),
          const Color(0xFFC7D2FE),
          const Color(0xFF4338CA),
          Icons.sync,
        ),
    };

    final description = discipline.statusDescription ??
        (discipline.status == DisciplineStatus.approved
            ? 'Aprovado por Média'
            : (discipline.status == DisciplineStatus.attention
                ? 'Em atenção'
                : 'Em andamento'));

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
          Icon(Icons.chevron_right, size: 16.0, color: textColor.withValues(alpha: 0.7)),
        ],
      ),
    );
  }

  Widget _buildGradesProgress(BuildContext context) {
    final theme = Theme.of(context);

    final gradeStrings = discipline.grades.isNotEmpty
        ? discipline.grades.map((g) {
            final gradeDisplay = g.grade.isNotEmpty ? g.grade : 'Pendente';
            return '${g.label}: $gradeDisplay';
          }).join('   ')
        : 'Sem avaliações registradas';

    final percent = ((discipline.currentGrade ?? 0) / 10.0).clamp(0.0, 1.0);
    final barColor = switch (discipline.status) {
      DisciplineStatus.attention => const Color(0xFFF59E0B),
      DisciplineStatus.approved => const Color(0xFF10B981),
      DisciplineStatus.inProgress => const Color(0xFF6366F1),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          gradeStrings,
          style: AppTextStyle.normal12.copyWith(
            fontSize: 11.0,
            color: theme.colorScheme.outline,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 6.0),
        ClipRRect(
          borderRadius: BorderRadius.circular(4.0),
          child: LinearProgressIndicator(
            value: percent,
            minHeight: 6.0,
            backgroundColor: theme.colorScheme.surfaceContainerHighest,
            color: barColor,
          ),
        ),
      ],
    );
  }

  Widget _buildNextEvaluation(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Icon(
          Icons.event,
          size: 14.0,
          color: discipline.status == DisciplineStatus.attention
              ? const Color(0xFFD97706)
              : theme.colorScheme.outline,
        ),
        const SizedBox(width: 4.0),
        Text(
          discipline.nextEvaluation!,
          style: AppTextStyle.normal12.copyWith(
            fontSize: 11.0,
            color: theme.colorScheme.outline,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ).expanded(),
      ],
    );
  }
}
