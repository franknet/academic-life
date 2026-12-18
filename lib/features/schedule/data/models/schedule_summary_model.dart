import 'package:academic_life/features/schedule/domain/entities/schedule_summary_entity.dart';

class ScheduleSummaryModel {
  final String? currentSemesterLabel;
  final String? currentSemesterCaption;

  const ScheduleSummaryModel({
    this.currentSemesterLabel,
    this.currentSemesterCaption,
  });

  factory ScheduleSummaryModel.fromJson(Map<String, dynamic> json) {
    return ScheduleSummaryModel(
      currentSemesterLabel: json['currentSemesterLabel']?.toString(),
      currentSemesterCaption: json['currentSemesterCaption']?.toString(),
    );
  }

  ScheduleSummaryEntity toEntity() {
    return ScheduleSummaryEntity(
      currentSemesterLabel: currentSemesterLabel,
      currentSemesterCaption: currentSemesterCaption,
    );
  }
}
