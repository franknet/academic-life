import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/core/utils/server_color_parser.dart';
import 'package:academic_life/features/disciplines/domain/entities/grade_entity.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class DisciplineGradeItem extends StatelessWidget {
  final GradeEntity grade;
  final VoidCallback onDelete;
  final VoidCallback? onTap;

  const DisciplineGradeItem({
    super.key,
    required this.grade,
    required this.onDelete,
    this.onTap,
  });

  String _resolveTypeLabel(AppLocalizations l10n) {
    if (grade.typeLabel != null && grade.typeLabel!.isNotEmpty) {
      return grade.typeLabel!;
    }
    return switch (grade.type) {
      'exam' => l10n.disciplineEvaluationTypeExam,
      'assignment' => l10n.disciplineEvaluationTypeAssignment,
      'activity' => l10n.disciplineEvaluationTypeActivity,
      'seminar' => l10n.disciplineEvaluationTypeSeminar,
      'final_exam' => l10n.disciplineEvaluationTypeFinalExam,
      final raw? when raw.isNotEmpty => raw,
      _ => l10n.disciplineGradeDefaultType,
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    final displayType = _resolveTypeLabel(l10n);
    final typeBg =
        parseServerHexColor(grade.typeBackgroundHex) ??
        theme.colorScheme.surfaceContainerHighest;
    final typeFg =
        parseServerHexColor(grade.typeColorHex) ?? theme.colorScheme.onSurface;
    final displayWeight =
        (grade.formattedWeight != null && grade.formattedWeight!.isNotEmpty)
        ? grade.formattedWeight!
        : (grade.weight != null && grade.weight!.isNotEmpty
              ? l10n.disciplineGradeWeightLabel(grade.weight!)
              : '');
    final displayDate = grade.date ?? '';
    final displayGrade =
        (grade.formattedGrade != null && grade.formattedGrade!.isNotEmpty)
        ? grade.formattedGrade!
        : (grade.grade.isNotEmpty ? grade.grade : '--');
    final gradeColor =
        parseServerHexColor(grade.gradeColorHex) ??
        (displayGrade != '--'
            ? theme.colorScheme.onSurface
            : theme.colorScheme.outline);

    return Material(
      color: theme.colorScheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(12.0),
      child: InkWell(
        borderRadius: BorderRadius.circular(12.0),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.0),
            border: Border.all(
              color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 36.0,
                height: 36.0,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Icon(
                  Icons.fact_check_outlined,
                  size: 20.0,
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(width: 12.0),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    grade.label.isNotEmpty
                        ? grade.label
                        : l10n.disciplineGradeUntitled,
                    style: AppTextStyle.bold14.copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 2.0),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6.0,
                          vertical: 2.0,
                        ),
                        decoration: BoxDecoration(
                          color: typeBg,
                          borderRadius: BorderRadius.circular(4.0),
                        ),
                        child: Text(
                          displayType,
                          style: AppTextStyle.normal12.copyWith(
                            fontSize: 10.0,
                            fontWeight: FontWeight.w600,
                            color: typeFg,
                          ),
                        ),
                      ),
                      if (displayWeight.isNotEmpty) ...[
                        const SizedBox(width: 6.0),
                        Text(
                          displayWeight,
                          style: AppTextStyle.normal12.copyWith(
                            fontSize: 11.0,
                            color: theme.colorScheme.outline,
                          ),
                        ),
                      ],
                      if (displayDate.isNotEmpty) ...[
                        const SizedBox(width: 6.0),
                        Text(
                          '• $displayDate',
                          style: AppTextStyle.normal12.copyWith(
                            fontSize: 11.0,
                            color: theme.colorScheme.outline,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ).expanded(),
              const SizedBox(width: 8.0),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 4.0,
                ),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(8.0),
                  border: Border.all(
                    color: theme.colorScheme.outlineVariant.withValues(
                      alpha: 0.4,
                    ),
                  ),
                ),
                child: Text(
                  displayGrade,
                  style: AppTextStyle.bold14.copyWith(color: gradeColor),
                ),
              ),
              const SizedBox(width: 4.0),
              IconButton(
                icon: const Icon(Icons.delete_outline, size: 20.0),
                color: theme.colorScheme.error,
                onPressed: onDelete,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
