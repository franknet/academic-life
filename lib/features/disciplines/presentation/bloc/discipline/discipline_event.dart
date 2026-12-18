import 'package:academic_life/features/disciplines/domain/entities/grade_entity.dart';
import 'package:equatable/equatable.dart';

abstract class DisciplineEvent extends Equatable {
  const DisciplineEvent();

  @override
  List<Object?> get props => [];
}

class DisciplineFetchEvent extends DisciplineEvent {
  final String? code;
  const DisciplineFetchEvent({this.code});

  @override
  List<Object?> get props => [code];
}

class DisciplineNameChangeEvent extends DisciplineEvent {
  final String text;
  const DisciplineNameChangeEvent({required this.text});

  @override
  List<Object?> get props => [text];
}

class DisciplineCodeChangeEvent extends DisciplineEvent {
  final String text;
  const DisciplineCodeChangeEvent({required this.text});

  @override
  List<Object?> get props => [text];
}

class DisciplineTeacherNameChangeEvent extends DisciplineEvent {
  final String text;
  const DisciplineTeacherNameChangeEvent({required this.text});

  @override
  List<Object?> get props => [text];
}

class DisciplineSemesterChangeEvent extends DisciplineEvent {
  final String text;
  const DisciplineSemesterChangeEvent({required this.text});

  @override
  List<Object?> get props => [text];
}

class DisciplineRoomChangeEvent extends DisciplineEvent {
  final String text;
  const DisciplineRoomChangeEvent({required this.text});

  @override
  List<Object?> get props => [text];
}

class DisciplineWorkloadChangeEvent extends DisciplineEvent {
  final String text;
  const DisciplineWorkloadChangeEvent({required this.text});

  @override
  List<Object?> get props => [text];
}

class DisciplineAbsenceLimitChangeEvent extends DisciplineEvent {
  final String text;
  const DisciplineAbsenceLimitChangeEvent({required this.text});

  @override
  List<Object?> get props => [text];
}

class DisciplineMinimumGradeChangeEvent extends DisciplineEvent {
  final String text;
  const DisciplineMinimumGradeChangeEvent({required this.text});

  @override
  List<Object?> get props => [text];
}

class DisciplineGradingSystemChangeEvent extends DisciplineEvent {
  final String system;
  const DisciplineGradingSystemChangeEvent({required this.system});

  @override
  List<Object?> get props => [system];
}

class DisciplineAddScheduleTimeEvent extends DisciplineEvent {
  final String time;
  const DisciplineAddScheduleTimeEvent({required this.time});

  @override
  List<Object?> get props => [time];
}

class DisciplineRemoveScheduleTimeEvent extends DisciplineEvent {
  final int index;
  const DisciplineRemoveScheduleTimeEvent({required this.index});

  @override
  List<Object?> get props => [index];
}

class DisciplineAddGradeEvent extends DisciplineEvent {
  final GradeEntity grade;
  const DisciplineAddGradeEvent({required this.grade});

  @override
  List<Object?> get props => [grade];
}

class DisciplineGradeEditEvent extends DisciplineEvent {
  final int index;
  final GradeEntity grade;

  const DisciplineGradeEditEvent({required this.index, required this.grade});

  @override
  List<Object?> get props => [index, grade];
}

class DisciplineGradeDeleteEvent extends DisciplineEvent {
  final String code;
  const DisciplineGradeDeleteEvent({required this.code});

  @override
  List<Object?> get props => [code];
}

class DisciplineSaveEvent extends DisciplineEvent {
  const DisciplineSaveEvent();
}

class DisciplineDeleteEvent extends DisciplineEvent {
  const DisciplineDeleteEvent();
}

class DisciplineFeedbackClearedEvent extends DisciplineEvent {
  const DisciplineFeedbackClearedEvent();
}
