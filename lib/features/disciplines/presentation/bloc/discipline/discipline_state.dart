import 'package:academic_life/features/disciplines/domain/entities/grade_entity.dart';
import 'package:flutter/material.dart';

enum DisciplinePageStatus { initial, loading, loaded, update, error }

@immutable
class DisciplinePageState {
  final DisciplinePageStatus status;
  final String disciplineName;
  final String teacherName;
  final List<GradeEntity> grades;

  const DisciplinePageState({
    required this.status,
    required this.disciplineName,
    required this.teacherName,
    required this.grades,
  });

  DisciplinePageState copyWith({
    DisciplinePageStatus? status,
    String? disciplineName,
    String? teacherName,
    List<GradeEntity>? grades,
  }) {
    return DisciplinePageState(
      status: status ?? this.status,
      disciplineName: disciplineName ?? this.disciplineName,
      teacherName: teacherName ?? this.teacherName,
      grades: grades ?? this.grades,
    );
  }
}
