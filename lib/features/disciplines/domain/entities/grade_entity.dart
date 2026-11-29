class GradeEntity {
  final String code;
  final String label;
  final String grade;
  final int? weight;
  final String? type;
  final String? date;
  final bool editing;

  const GradeEntity({
    required this.code,
    this.label = '',
    this.grade = '',
    this.weight,
    this.type,
    this.date,
    this.editing = false,
  });

  GradeEntity copyWith({
    String? code,
    String? label,
    String? grade,
    int? weight,
    String? type,
    String? date,
    bool? editing,
  }) {
    return GradeEntity(
      code: code ?? this.code,
      label: label ?? this.label,
      grade: grade ?? this.grade,
      weight: weight ?? this.weight,
      type: type ?? this.type,
      date: date ?? this.date,
      editing: editing ?? this.editing,
    );
  }

  GradeEntity copy({
    String? code,
    String? label,
    String? grade,
    int? weight,
    bool? editing,
  }) => copyWith(
    code: code,
    label: label,
    grade: grade,
    weight: weight,
    editing: editing,
  );
}
