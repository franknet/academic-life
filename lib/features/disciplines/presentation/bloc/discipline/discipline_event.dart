abstract class DisciplineEvent {}

class DisciplineAddGradeEvent extends DisciplineEvent {}

class DisciplineFetchEvent extends DisciplineEvent {}

class DisciplineNameChangeEvent extends DisciplineEvent {
  final String text;
  DisciplineNameChangeEvent({required this.text});
}

class DisciplineTeacherNameChangeEvent extends DisciplineEvent {
  final String text;
  DisciplineTeacherNameChangeEvent({required this.text});
}

class DisciplineGradeEditEvent extends DisciplineEvent {
  final int index;
  final String? label;
  final String? grade;
  final String? weight;

  DisciplineGradeEditEvent({
    required this.index,
    this.label,
    this.grade,
    this.weight,
  });
}

class DisciplineGradeDeleteEvent extends DisciplineEvent {
  final String code;
  DisciplineGradeDeleteEvent({required this.code});
}

class DisciplineSaveEvent extends DisciplineEvent {}
