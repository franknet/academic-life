import 'package:academic_life/features/disciplines/domain/entities/grade_entity.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

enum DisciplinePageStatus { initial, loading, loaded, update, success, deleted, error }

@immutable
class DisciplinePageState extends Equatable {
  final DisciplinePageStatus status;
  final String disciplineName;
  final String disciplineCode;
  final String teacherName;
  final String semester;
  final String room;
  final String color;
  final String workloadHours;
  final String absenceLimit;
  final double minimumGrade;
  final String gradingSystem;
  final List<String> scheduleTimes;
  final List<GradeEntity> grades;

  const DisciplinePageState({
    required this.status,
    required this.disciplineName,
    this.disciplineCode = '',
    required this.teacherName,
    this.semester = '2024.2',
    this.room = '',
    this.color = 'indigo',
    this.workloadHours = '60h',
    this.absenceLimit = '15 faltas ou 25%',
    this.minimumGrade = 7.0,
    this.gradingSystem = 'arithmetic',
    this.scheduleTimes = const ['Segunda: 19:00 - 21:40'],
    required this.grades,
  });

  DisciplinePageState copyWith({
    DisciplinePageStatus? status,
    String? disciplineName,
    String? disciplineCode,
    String? teacherName,
    String? semester,
    String? room,
    String? color,
    String? workloadHours,
    String? absenceLimit,
    double? minimumGrade,
    String? gradingSystem,
    List<String>? scheduleTimes,
    List<GradeEntity>? grades,
  }) {
    return DisciplinePageState(
      status: status ?? this.status,
      disciplineName: disciplineName ?? this.disciplineName,
      disciplineCode: disciplineCode ?? this.disciplineCode,
      teacherName: teacherName ?? this.teacherName,
      semester: semester ?? this.semester,
      room: room ?? this.room,
      color: color ?? this.color,
      workloadHours: workloadHours ?? this.workloadHours,
      absenceLimit: absenceLimit ?? this.absenceLimit,
      minimumGrade: minimumGrade ?? this.minimumGrade,
      gradingSystem: gradingSystem ?? this.gradingSystem,
      scheduleTimes: scheduleTimes ?? this.scheduleTimes,
      grades: grades ?? this.grades,
    );
  }

  @override
  List<Object?> get props => [
    status,
    disciplineName,
    disciplineCode,
    teacherName,
    semester,
    room,
    color,
    workloadHours,
    absenceLimit,
    minimumGrade,
    gradingSystem,
    scheduleTimes,
    grades,
  ];
}
