class GradeEntity {
  final String code;
  final String label;
  final String grade;
  final String? weight;

  GradeEntity({
    required this.label,
    required this.grade,
    this.weight,
    required this.code,
  });
}
