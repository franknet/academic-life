import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/disciplines/domain/entities/grade_entity.dart';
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
  late final TextEditingController _titleController;
  late final TextEditingController _weightController;
  late final TextEditingController _dateController;
  late final TextEditingController _gradeController;
  late String _selectedType;

  final List<String> _evaluationTypes = [
    'Prova',
    'Trabalho',
    'Atividade',
    'Seminário',
    'Exame',
  ];

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.initialGrade?.label ?? '');
    _weightController = TextEditingController(
      text: widget.initialGrade?.weight != null ? '${widget.initialGrade!.weight}%' : '30%',
    );
    _dateController = TextEditingController(text: widget.initialGrade?.date ?? '28/10/2024');
    _gradeController = TextEditingController(text: widget.initialGrade?.grade ?? '');
    _selectedType = widget.initialGrade?.type ?? 'Prova';
  }

  @override
  void dispose() {
    _titleController.dispose();
    _weightController.dispose();
    _dateController.dispose();
    _gradeController.dispose();
    super.dispose();
  }

  void _submit() {
    final title = _titleController.text.trim();
    if (title.isEmpty) return;

    final weightClean = _weightController.text.replaceAll('%', '').trim();
    final weight = int.tryParse(weightClean) ?? 30;

    final gradeEntity = GradeEntity(
      code: widget.initialGrade?.code ?? 'g_${DateTime.now().millisecondsSinceEpoch}',
      label: title,
      grade: _gradeController.text.trim(),
      weight: weight,
      type: _selectedType,
      date: _dateController.text.trim(),
    );

    widget.onSave(gradeEntity);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
                    color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6),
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
                        'Nova Avaliação',
                        style: AppTextStyle.bold18.copyWith(
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 2.0),
                      Text(
                        'Insira os detalhes da prova, trabalho ou atividade',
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
              // Title input
              Text(
                'Título da Avaliação *',
                style: AppTextStyle.bold12.copyWith(color: theme.colorScheme.onSurface),
              ),
              const SizedBox(height: 6.0),
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.edit_note),
                  hintText: 'Ex: Prova 1 (P1), Trabalho Prático',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
              ),
              const SizedBox(height: 14.0),
              // Type Chips
              Text(
                'Tipo de Avaliação *',
                style: AppTextStyle.bold12.copyWith(color: theme.colorScheme.onSurface),
              ),
              const SizedBox(height: 6.0),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _evaluationTypes.map((type) {
                    final isSelected = type == _selectedType;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: ChoiceChip(
                        label: Text(type),
                        selected: isSelected,
                        onSelected: (selected) {
                          if (selected) setState(() => _selectedType = type);
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 14.0),
              // Weight and Date Grid
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Peso / Porcentagem *',
                        style: AppTextStyle.bold12.copyWith(
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 6.0),
                      TextFormField(
                        controller: _weightController,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.pie_chart_outline),
                          hintText: 'Ex: 30% ou 3.0',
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
                        'Data da Avaliação',
                        style: AppTextStyle.bold12.copyWith(
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 6.0),
                      TextFormField(
                        controller: _dateController,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.calendar_today_outlined),
                          hintText: 'Ex: 28/10/2024',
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
              // Grade input card
              Container(
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(14.0),
                  border: Border.all(
                    color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Nota Obtida (Opcional)',
                          style: AppTextStyle.bold14.copyWith(
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        Text(
                          'Deixe em branco se pendente',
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
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        textAlign: TextAlign.center,
                        style: AppTextStyle.bold18,
                        decoration: InputDecoration(
                          hintText: '--',
                          contentPadding: const EdgeInsets.symmetric(vertical: 8.0),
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
              // Buttons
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
                    child: const Text('Cancelar', style: AppTextStyle.bold14),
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
                    label: const Text('Salvar Nota', style: AppTextStyle.bold14),
                  ).expanded(flex: 2),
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
