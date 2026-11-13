import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/disciplines/domain/entities/grade_entity.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class DisciplineGradeItem extends StatefulWidget {
  final GradeEntity grade;
  final VoidCallback onDelete;
  final Function(String? label, String? grade, String? weight) onEdited;

  const DisciplineGradeItem({
    super.key,
    required this.grade,
    required this.onDelete,
    required this.onEdited,
  });

  @override
  State<DisciplineGradeItem> createState() => _DisciplineGradeItemState();
}

class _DisciplineGradeItemState extends State<DisciplineGradeItem> {
  late final _labelController = TextEditingController(text: widget.grade.label);
  late final _gradeController = TextEditingController(text: widget.grade.grade);
  late final _weightController = TextEditingController(
    text: "${widget.grade.weight ?? ''}",
  );

  @override
  void dispose() {
    _labelController.dispose();
    _gradeController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      spacing: 8.0,
      children: [
        TextFormField(
          controller: _labelController,
          onChanged: (value) => widget.onEdited(value, null, null),
          decoration: InputDecoration(
            floatingLabelBehavior: FloatingLabelBehavior.always,
            floatingLabelStyle: AppTextStyle.normal12,
            labelText: "descrição",
            border: OutlineInputBorder(),
          ),
        ).expanded(),

        TextFormField(
          controller: _gradeController,
          onChanged: (value) => widget.onEdited(null, value, null),
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          decoration: InputDecoration(
            floatingLabelBehavior: FloatingLabelBehavior.always,
            floatingLabelStyle: AppTextStyle.normal12,
            labelText: "nota",
            border: OutlineInputBorder(),
          ),
        ).sized(width: 60),

        TextFormField(
          controller: _weightController,
          onChanged: (value) => widget.onEdited(null, null, value),
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          decoration: InputDecoration(
            floatingLabelBehavior: FloatingLabelBehavior.always,
            floatingLabelStyle: AppTextStyle.normal12,
            labelText: "peso",
            border: OutlineInputBorder(),
          ),
        ).sized(width: 60),

        IconButton(
          onPressed: () => widget.onDelete(),
          icon: Icon(Icons.delete_outline),
        ).sized(width: 40),
      ],
    );
  }
}
