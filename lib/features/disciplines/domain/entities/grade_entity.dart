class GradeEntity {
  String code;
  String label;
  String grade;
  int? weight;
  bool editing;

  GradeEntity({
    required this.code,
    this.label = "",
    this.grade = "",
    this.weight,
    this.editing = false,
  });

  GradeEntity copy({
    String? code,
    String? label,
    String? grade,
    int? weight,
    bool? editing,
  }) {
    return GradeEntity(
      code: code ?? this.code,
      label: label ?? this.label,
      grade: grade ?? this.grade,
      weight: weight ?? this.weight,
      editing: editing ?? this.editing,
    );
  }

  void update({String? label, String? grade, int? weight, bool? editing}) {
    this.label = label ?? this.label;
    this.grade = grade ?? this.grade;
    this.weight = weight ?? this.weight;
    this.editing = editing ?? this.editing;
  }
}
