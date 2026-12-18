import 'package:equatable/equatable.dart';

class ScheduleSummaryEntity extends Equatable {
  final String? currentSemesterLabel;
  final String? currentSemesterCaption;

  const ScheduleSummaryEntity({
    this.currentSemesterLabel,
    this.currentSemesterCaption,
  });

  @override
  List<Object?> get props => [currentSemesterLabel, currentSemesterCaption];
}
