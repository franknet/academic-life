import 'package:equatable/equatable.dart';

class DisciplineFilterOptionEntity extends Equatable {
  final String key;
  final String label;
  final int? count;
  final String? dotColorHex;
  final String? borderColorHex;
  final String? textColorHex;

  const DisciplineFilterOptionEntity({
    required this.key,
    required this.label,
    this.count,
    this.dotColorHex,
    this.borderColorHex,
    this.textColorHex,
  });

  @override
  List<Object?> get props => [
    key,
    label,
    count,
    dotColorHex,
    borderColorHex,
    textColorHex,
  ];
}

class DisciplinesSummaryEntity extends Equatable {
  final String? averageLabel;
  final String? averageScaleLabel;
  final String? trendLabel;
  final String? trendColorHex;
  final String? trendBackgroundHex;
  final double? progressRatio;
  final String? progressLabel;
  final String? progressColorHex;
  final String? activeDisciplinesValue;
  final String? activeDisciplinesSubtitle;
  final String? activeDisciplinesSubtitleColorHex;
  final String? approvalsValue;
  final String? approvalsSubtitle;
  final String? approvalsSubtitleColorHex;
  final String? approvalsIconColorHex;
  final String? currentSemesterLabel;
  final List<DisciplineFilterOptionEntity> filters;

  const DisciplinesSummaryEntity({
    this.averageLabel,
    this.averageScaleLabel,
    this.trendLabel,
    this.trendColorHex,
    this.trendBackgroundHex,
    this.progressRatio,
    this.progressLabel,
    this.progressColorHex,
    this.activeDisciplinesValue,
    this.activeDisciplinesSubtitle,
    this.activeDisciplinesSubtitleColorHex,
    this.approvalsValue,
    this.approvalsSubtitle,
    this.approvalsSubtitleColorHex,
    this.approvalsIconColorHex,
    this.currentSemesterLabel,
    this.filters = const [],
  });

  @override
  List<Object?> get props => [
    averageLabel,
    averageScaleLabel,
    trendLabel,
    trendColorHex,
    trendBackgroundHex,
    progressRatio,
    progressLabel,
    progressColorHex,
    activeDisciplinesValue,
    activeDisciplinesSubtitle,
    activeDisciplinesSubtitleColorHex,
    approvalsValue,
    approvalsSubtitle,
    approvalsSubtitleColorHex,
    approvalsIconColorHex,
    currentSemesterLabel,
    filters,
  ];
}
