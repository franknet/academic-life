import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/disciplines/domain/entities/grade_entity.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class DisciplineGradeItem extends StatelessWidget {
  final GradeEntity grade;
  final VoidCallback onDelete;
  final Function(String? label, String? grade, String? weight)? onEdited;
  final VoidCallback? onTap;

  const DisciplineGradeItem({
    super.key,
    required this.grade,
    required this.onDelete,
    this.onEdited,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final displayType = grade.type ?? 'Avaliação';
    final displayWeight = grade.weight != null ? 'Peso: ${grade.weight}%' : '';
    final displayDate = grade.date ?? '';

    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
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
                grade.label.isNotEmpty ? grade.label : 'Avaliação sem nome',
                style: AppTextStyle.bold14.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 2.0),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 2.0),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(4.0),
                    ),
                    child: Text(
                      displayType,
                      style: AppTextStyle.normal12.copyWith(
                        fontSize: 10.0,
                        fontWeight: FontWeight.w600,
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
            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(8.0),
              border: Border.all(
                color: theme.colorScheme.outlineVariant.withValues(alpha: 0.4),
              ),
            ),
            child: Text(
              grade.grade.isNotEmpty ? grade.grade : '--',
              style: AppTextStyle.bold14.copyWith(
                color: grade.grade.isNotEmpty
                    ? theme.colorScheme.onSurface
                    : theme.colorScheme.outline,
              ),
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
    );
  }
}
