import 'package:equatable/equatable.dart';

class GradeEntity extends Equatable {
  final String code;
  final String label;
  final String grade;
  final String? weight;
  final String? type;
  final String? date;
  final bool editing;

  // Server-computed display & styling fields
  final String? typeLabel;
  final String? typeColorHex;
  final String? typeBackgroundHex;
  final String? formattedWeight;
  final String? formattedGrade;
  final String? gradeColorHex;

  const GradeEntity({
    required this.code,
    this.label = '',
    this.grade = '',
    this.weight,
    this.type,
    this.date,
    this.editing = false,
    this.typeLabel,
    this.typeColorHex,
    this.typeBackgroundHex,
    this.formattedWeight,
    this.formattedGrade,
    this.gradeColorHex,
  });

  GradeEntity copyWith({
    String? code,
    String? label,
    String? grade,
    String? weight,
    String? type,
    String? date,
    bool? editing,
    String? typeLabel,
    String? typeColorHex,
    String? typeBackgroundHex,
    String? formattedWeight,
    String? formattedGrade,
    String? gradeColorHex,
  }) {
    return GradeEntity(
      code: code ?? this.code,
      label: label ?? this.label,
      grade: grade ?? this.grade,
      weight: weight ?? this.weight,
      type: type ?? this.type,
      date: date ?? this.date,
      editing: editing ?? this.editing,
      typeLabel: typeLabel ?? this.typeLabel,
      typeColorHex: typeColorHex ?? this.typeColorHex,
      typeBackgroundHex: typeBackgroundHex ?? this.typeBackgroundHex,
      formattedWeight: formattedWeight ?? this.formattedWeight,
      formattedGrade: formattedGrade ?? this.formattedGrade,
      gradeColorHex: gradeColorHex ?? this.gradeColorHex,
    );
  }

  @override
  List<Object?> get props => [
    code,
    label,
    grade,
    weight,
    type,
    date,
    editing,
    typeLabel,
    typeColorHex,
    typeBackgroundHex,
    formattedWeight,
    formattedGrade,
    gradeColorHex,
  ];
}
