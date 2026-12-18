import 'package:academic_life/features/disciplines/domain/entities/disciplines_summary_entity.dart';

class DisciplineFilterOptionModel {
  final String key;
  final String label;
  final int? count;
  final String? dotColorHex;
  final String? borderColorHex;
  final String? textColorHex;

  const DisciplineFilterOptionModel({
    required this.key,
    required this.label,
    this.count,
    this.dotColorHex,
    this.borderColorHex,
    this.textColorHex,
  });

  factory DisciplineFilterOptionModel.fromJson(Map<String, dynamic> json) {
    return DisciplineFilterOptionModel(
      key: json['key']?.toString() ?? '',
      label: json['label']?.toString() ?? '',
      count: (json['count'] as num?)?.toInt(),
      dotColorHex: json['dotColorHex']?.toString(),
      borderColorHex: json['borderColorHex']?.toString(),
      textColorHex: json['textColorHex']?.toString(),
    );
  }

  DisciplineFilterOptionEntity toEntity() {
    return DisciplineFilterOptionEntity(
      key: key,
      label: label,
      count: count,
      dotColorHex: dotColorHex,
      borderColorHex: borderColorHex,
      textColorHex: textColorHex,
    );
  }
}

class DisciplinesSummaryModel {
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
  final List<DisciplineFilterOptionModel> filters;

  const DisciplinesSummaryModel({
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

  factory DisciplinesSummaryModel.fromJson(Map<String, dynamic> json) {
    final rawFilters = json['filters'];
    final parsedFilters = rawFilters is List
        ? rawFilters
              .whereType<Map>()
              .map(
                (item) => DisciplineFilterOptionModel.fromJson(
                  Map<String, dynamic>.from(item),
                ),
              )
              .toList()
        : <DisciplineFilterOptionModel>[];

    return DisciplinesSummaryModel(
      averageLabel: json['averageLabel']?.toString(),
      averageScaleLabel: json['averageScaleLabel']?.toString(),
      trendLabel: json['trendLabel']?.toString(),
      trendColorHex: json['trendColorHex']?.toString(),
      trendBackgroundHex: json['trendBackgroundHex']?.toString(),
      progressRatio: (json['progressRatio'] as num?)?.toDouble(),
      progressLabel: json['progressLabel']?.toString(),
      progressColorHex: json['progressColorHex']?.toString(),
      activeDisciplinesValue: json['activeDisciplinesValue']?.toString(),
      activeDisciplinesSubtitle: json['activeDisciplinesSubtitle']?.toString(),
      activeDisciplinesSubtitleColorHex:
          json['activeDisciplinesSubtitleColorHex']?.toString(),
      approvalsValue: json['approvalsValue']?.toString(),
      approvalsSubtitle: json['approvalsSubtitle']?.toString(),
      approvalsSubtitleColorHex: json['approvalsSubtitleColorHex']?.toString(),
      approvalsIconColorHex: json['approvalsIconColorHex']?.toString(),
      currentSemesterLabel: json['currentSemesterLabel']?.toString(),
      filters: parsedFilters,
    );
  }

  DisciplinesSummaryEntity toEntity() {
    return DisciplinesSummaryEntity(
      averageLabel: averageLabel,
      averageScaleLabel: averageScaleLabel,
      trendLabel: trendLabel,
      trendColorHex: trendColorHex,
      trendBackgroundHex: trendBackgroundHex,
      progressRatio: progressRatio,
      progressLabel: progressLabel,
      progressColorHex: progressColorHex,
      activeDisciplinesValue: activeDisciplinesValue,
      activeDisciplinesSubtitle: activeDisciplinesSubtitle,
      activeDisciplinesSubtitleColorHex: activeDisciplinesSubtitleColorHex,
      approvalsValue: approvalsValue,
      approvalsSubtitle: approvalsSubtitle,
      approvalsSubtitleColorHex: approvalsSubtitleColorHex,
      approvalsIconColorHex: approvalsIconColorHex,
      currentSemesterLabel: currentSemesterLabel,
      filters: filters.map((f) => f.toEntity()).toList(),
    );
  }
}
