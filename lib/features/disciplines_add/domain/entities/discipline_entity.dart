import 'package:academic_life/features/disciplines_add/domain/entities/grade_entity.dart';

class DisciplineEntity {
  final String code;
  final String name;

  final String professor;
  final String semester;
  final String? color;
  final List<GradeEntity> grades;

  DisciplineEntity({
    required this.name,
    required this.code,
    required this.professor,
    required this.semester,
    this.color,
    this.grades = const [],
  });
}
