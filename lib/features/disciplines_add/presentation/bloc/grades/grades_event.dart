import 'package:academic_life/features/disciplines_add/domain/entities/grade_entity.dart';
import 'package:equatable/equatable.dart';

abstract class GradesEvent extends Equatable {
  @override
  List<GradeEntity?> get props => [];
}

class GradesAddEvent extends GradesEvent {
  final GradeEntity grade;

  GradesAddEvent({required this.grade});

  @override
  List<GradeEntity?> get props => props..add(grade);
}

class GradesRemoveEvent extends GradesEvent {
  final GradeEntity grade;

  GradesRemoveEvent({required this.grade});

  @override
  List<GradeEntity?> get props => props..remove(grade);
}
