import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/disciplines/domain/entities/grade_entity.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class NewGradeBottomSheet extends StatefulWidget {
  final GradeEntity? initialGrade;
  final ValueChanged<GradeEntity> onSave;

  const NewGradeBottomSheet({
    super.key,
    this.initialGrade,
    required this.onSave,
  });

  @override
  State<NewGradeBottomSheet> createState() => _NewGradeBottomSheetState();
}

class _NewGradeBottomSheetState extends State<NewGradeBottomSheet> {
  static const List<String> _evaluationTypeKeys = [
    'exam',
    'assignment',
    'activity',
    'seminar',
    'final_exam',
  ];

  late final TextEditingController _titleController;
  late final TextEditingController _weightController;
  late final TextEditingController _dateController;
  late final TextEditingController _gradeController;
  String? _selectedType;

  bool get _isEditing => widget.initialGrade != null;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
      text: widget.initialGrade?.label ?? '',
    );
    _weightController = TextEditingController(
      text: widget.initialGrade?.weight ?? '',
    );
    _dateController = TextEditingController(
      text: widget.initialGrade?.date ?? '',
    );
    _gradeController = TextEditingController(
      text: widget.initialGrade?.grade ?? '',
    );
    _selectedType = widget.initialGrade?.type;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _weightController.dispose();
    _dateController.dispose();
    _gradeController.dispose();
    super.dispose();
  }

  String _localizeType(AppLocalizations l10n, String key) {
    return switch (key) {
      'exam' => l10n.disciplineEvaluationTypeExam,
      'assignment' => l10n.disciplineEvaluationTypeAssignment,
      'activity' => l10n.disciplineEvaluationTypeActivity,
      'seminar' => l10n.disciplineEvaluationTypeSeminar,
      'final_exam' => l10n.disciplineEvaluationTypeFinalExam,
      _ => key,
    };
  }

  void _submit() {
    final weight = _weightController.text.trim();
    final date = _dateController.text.trim();
    final type = _selectedType?.trim();

    final gradeEntity = GradeEntity(
      code:
          widget.initialGrade?.code ??
          'g_${DateTime.now().millisecondsSinceEpoch}',
      label: _titleController.text.trim(),
      grade: _gradeController.text.trim(),
      weight: weight.isEmpty ? null : weight,
      type: (type == null || type.isEmpty) ? null : type,
      date: date.isEmpty ? null : date,
    );

    widget.onSave(gradeEntity);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: theme.scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24.0)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 48.0,
                  height: 5.0,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.outlineVariant.withValues(
                      alpha: 0.6,
                    ),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
              ),
              const SizedBox(height: 16.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _isEditing
                            ? l10n.disciplineEditGradeTitle
                            : l10n.disciplineNewGradeTitle,
                        style: AppTextStyle.bold18.copyWith(
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 2.0),
                      Text(
                        l10n.disciplineNewGradeSubtitle,
                        style: AppTextStyle.normal12.copyWith(
                          color: theme.colorScheme.outline,
                        ),
                      ),
                    ],
                  ).expanded(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 16.0),
              Text(
                l10n.disciplineGradeTitleLabel,
                style: AppTextStyle.bold12.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 6.0),
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.edit_note),
                  hintText: l10n.disciplineGradeTitleHint,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
              ),
              const SizedBox(height: 14.0),
              Text(
                l10n.disciplineGradeTypeLabel,
                style: AppTextStyle.bold12.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 6.0),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _evaluationTypeKeys.map((typeKey) {
                    final isSelected = typeKey == _selectedType;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: ChoiceChip(
                        label: Text(_localizeType(l10n, typeKey)),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(
                            () => _selectedType = selected ? typeKey : null,
                          );
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 14.0),
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.disciplineGradeWeightFieldLabel,
                        style: AppTextStyle.bold12.copyWith(
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 6.0),
                      TextFormField(
                        controller: _weightController,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.pie_chart_outline),
                          hintText: l10n.disciplineGradeWeightHint,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                      ),
                    ],
                  ).expanded(),
                  const SizedBox(width: 12.0),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.disciplineGradeDateLabel,
                        style: AppTextStyle.bold12.copyWith(
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 6.0),
                      TextFormField(
                        controller: _dateController,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.calendar_today_outlined),
                          hintText: l10n.disciplineGradeDateHint,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                      ),
                    ],
                  ).expanded(),
                ],
              ),
              const SizedBox(height: 14.0),
              Container(
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(14.0),
                  border: Border.all(
                    color: theme.colorScheme.outlineVariant.withValues(
                      alpha: 0.5,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.disciplineGradeObtainedLabel,
                          style: AppTextStyle.bold14.copyWith(
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        Text(
                          l10n.disciplineGradeObtainedHint,
                          style: AppTextStyle.normal12.copyWith(
                            color: theme.colorScheme.outline,
                          ),
                        ),
                      ],
                    ).expanded(),
                    SizedBox(
                      width: 80.0,
                      child: TextFormField(
                        controller: _gradeController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        textAlign: TextAlign.center,
                        style: AppTextStyle.bold18,
                        decoration: InputDecoration(
                          hintText: '--',
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 8.0,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20.0),
              Row(
                children: [
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, 48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(
                      l10n.disciplineCancelAction,
                      style: AppTextStyle.bold14,
                    ),
                  ).expanded(),
                  const SizedBox(width: 12.0),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(0, 48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                    onPressed: _submit,
                    icon: const Icon(Icons.check, size: 18.0),
                    label: Text(
                      l10n.disciplineSaveGradeAction,
                      style: AppTextStyle.bold14,
                    ),
                  ).expanded(),
                ],
              ),
              const SizedBox(height: 8.0),
            ],
          ),
        ),
      ),
    );
  }
}
