import 'package:academic_life/features/dashboard/domain/entities/dashboard_summary_entity.dart';

class DashboardGradePointModel {
  final String label;
  final String? valueLabel;
  final double? normalizedRatio;
  final String? colorHex;

  const DashboardGradePointModel({
    required this.label,
    this.valueLabel,
    this.normalizedRatio,
    this.colorHex,
  });

  factory DashboardGradePointModel.fromJson(Map<String, dynamic> json) {
    return DashboardGradePointModel(
      label: json['label']?.toString() ?? '',
      valueLabel: json['valueLabel']?.toString(),
      normalizedRatio: (json['normalizedRatio'] as num?)?.toDouble(),
      colorHex: json['colorHex']?.toString(),
    );
  }

  DashboardGradePointEntity toEntity() {
    return DashboardGradePointEntity(
      label: label,
      valueLabel: valueLabel,
      normalizedRatio: normalizedRatio,
      colorHex: colorHex,
    );
  }
}

class DashboardUpcomingEventModel {
  final String? id;
  final String title;
  final String? description;
  final String? categoryLabel;
  final String? metaBadgeLabel;
  final String? dateTimeLabel;
  final String? locationLabel;
  final String? iconKey;
  final String? badgeColorHex;
  final String? badgeBackgroundHex;
  final String? badgeBorderHex;
  final String? metaColorHex;
  final String? metaBackgroundHex;

  const DashboardUpcomingEventModel({
    this.id,
    required this.title,
    this.description,
    this.categoryLabel,
    this.metaBadgeLabel,
    this.dateTimeLabel,
    this.locationLabel,
    this.iconKey,
    this.badgeColorHex,
    this.badgeBackgroundHex,
    this.badgeBorderHex,
    this.metaColorHex,
    this.metaBackgroundHex,
  });

  factory DashboardUpcomingEventModel.fromJson(Map<String, dynamic> json) {
    return DashboardUpcomingEventModel(
      id: json['id']?.toString(),
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString(),
      categoryLabel: json['categoryLabel']?.toString(),
      metaBadgeLabel: json['metaBadgeLabel']?.toString(),
      dateTimeLabel: json['dateTimeLabel']?.toString(),
      locationLabel: json['locationLabel']?.toString(),
      iconKey: json['iconKey']?.toString(),
      badgeColorHex: json['badgeColorHex']?.toString(),
      badgeBackgroundHex: json['badgeBackgroundHex']?.toString(),
      badgeBorderHex: json['badgeBorderHex']?.toString(),
      metaColorHex: json['metaColorHex']?.toString(),
      metaBackgroundHex: json['metaBackgroundHex']?.toString(),
    );
  }

  DashboardUpcomingEventEntity toEntity() {
    return DashboardUpcomingEventEntity(
      id: id,
      title: title,
      description: description,
      categoryLabel: categoryLabel,
      metaBadgeLabel: metaBadgeLabel,
      dateTimeLabel: dateTimeLabel,
      locationLabel: locationLabel,
      iconKey: iconKey,
      badgeColorHex: badgeColorHex,
      badgeBackgroundHex: badgeBackgroundHex,
      badgeBorderHex: badgeBorderHex,
      metaColorHex: metaColorHex,
      metaBackgroundHex: metaBackgroundHex,
    );
  }
}

class DashboardNextPaymentModel {
  final String? id;
  final String? referenceLabel;
  final String? dueBadgeLabel;
  final String? dueBadgeColorHex;
  final String? dueBadgeBackgroundHex;
  final String? formattedValue;
  final String? dueDateLabel;
  final String? courseLabel;
  final String? savingsMessage;
  final String? punctualityValueLabel;
  final String? savingsColorHex;
  final String? savingsBackgroundHex;
  final String? paymentCode;

  const DashboardNextPaymentModel({
    this.id,
    this.referenceLabel,
    this.dueBadgeLabel,
    this.dueBadgeColorHex,
    this.dueBadgeBackgroundHex,
    this.formattedValue,
    this.dueDateLabel,
    this.courseLabel,
    this.savingsMessage,
    this.punctualityValueLabel,
    this.savingsColorHex,
    this.savingsBackgroundHex,
    this.paymentCode,
  });

  factory DashboardNextPaymentModel.fromJson(Map<String, dynamic> json) {
    return DashboardNextPaymentModel(
      id: json['id']?.toString(),
      referenceLabel: json['referenceLabel']?.toString(),
      dueBadgeLabel: json['dueBadgeLabel']?.toString(),
      dueBadgeColorHex: json['dueBadgeColorHex']?.toString(),
      dueBadgeBackgroundHex: json['dueBadgeBackgroundHex']?.toString(),
      formattedValue: json['formattedValue']?.toString(),
      dueDateLabel: json['dueDateLabel']?.toString(),
      courseLabel: json['courseLabel']?.toString(),
      savingsMessage: json['savingsMessage']?.toString(),
      punctualityValueLabel: json['punctualityValueLabel']?.toString(),
      savingsColorHex: json['savingsColorHex']?.toString(),
      savingsBackgroundHex: json['savingsBackgroundHex']?.toString(),
      paymentCode: json['paymentCode']?.toString(),
    );
  }

  DashboardNextPaymentEntity toEntity() {
    return DashboardNextPaymentEntity(
      id: id,
      referenceLabel: referenceLabel,
      dueBadgeLabel: dueBadgeLabel,
      dueBadgeColorHex: dueBadgeColorHex,
      dueBadgeBackgroundHex: dueBadgeBackgroundHex,
      formattedValue: formattedValue,
      dueDateLabel: dueDateLabel,
      courseLabel: courseLabel,
      savingsMessage: savingsMessage,
      punctualityValueLabel: punctualityValueLabel,
      savingsColorHex: savingsColorHex,
      savingsBackgroundHex: savingsBackgroundHex,
      paymentCode: paymentCode,
    );
  }
}

class DashboardSummaryModel {
  final String? greetingName;
  final String? greetingSubtitle;
  final String? currentSemesterLabel;
  final String? currentSemesterCaption;
  final String? averageLabel;
  final String? averageScaleLabel;
  final String? performanceBadgeLabel;
  final String? performanceBadgeColorHex;
  final String? performanceBadgeBackgroundHex;
  final String? trendLabel;
  final String? trendColorHex;
  final String? trendBackgroundHex;
  final double? progressRatio;
  final String? progressLabel;
  final String? progressColorHex;
  final String? insightMessage;
  final String? activeDisciplinesBadge;
  final String? activeDisciplinesBadgeColorHex;
  final String? activeDisciplinesBadgeBackgroundHex;
  final String? activeDisciplinesValue;
  final String? activeDisciplinesSubtitle;
  final String? approvalRateBadge;
  final String? approvalRateBadgeColorHex;
  final String? approvalRateBadgeBackgroundHex;
  final String? approvalRateValue;
  final String? approvalRateSubtitle;
  final String? approvalRateSubtitleColorHex;
  final String? gradeEvolutionSubtitle;
  final String? gradeEvolutionAverageLabel;
  final List<DashboardGradePointModel> gradeEvolutionPoints;
  final double? gradeEvolutionMinLineRatio;
  final String? gradeEvolutionLastGradeLabel;
  final String? gradeEvolutionLastGradeDateLabel;
  final String? gradeEvolutionMinPassingLabel;
  final String? gradeEvolutionLineColorHex;
  final int? upcomingEventsCount;
  final int? totalUpcomingEventsCount;
  final List<DashboardUpcomingEventModel> upcomingEvents;
  final DashboardNextPaymentModel? nextPayment;

  const DashboardSummaryModel({
    this.greetingName,
    this.greetingSubtitle,
    this.currentSemesterLabel,
    this.currentSemesterCaption,
    this.averageLabel,
    this.averageScaleLabel,
    this.performanceBadgeLabel,
    this.performanceBadgeColorHex,
    this.performanceBadgeBackgroundHex,
    this.trendLabel,
    this.trendColorHex,
    this.trendBackgroundHex,
    this.progressRatio,
    this.progressLabel,
    this.progressColorHex,
    this.insightMessage,
    this.activeDisciplinesBadge,
    this.activeDisciplinesBadgeColorHex,
    this.activeDisciplinesBadgeBackgroundHex,
    this.activeDisciplinesValue,
    this.activeDisciplinesSubtitle,
    this.approvalRateBadge,
    this.approvalRateBadgeColorHex,
    this.approvalRateBadgeBackgroundHex,
    this.approvalRateValue,
    this.approvalRateSubtitle,
    this.approvalRateSubtitleColorHex,
    this.gradeEvolutionSubtitle,
    this.gradeEvolutionAverageLabel,
    this.gradeEvolutionPoints = const [],
    this.gradeEvolutionMinLineRatio,
    this.gradeEvolutionLastGradeLabel,
    this.gradeEvolutionLastGradeDateLabel,
    this.gradeEvolutionMinPassingLabel,
    this.gradeEvolutionLineColorHex,
    this.upcomingEventsCount,
    this.totalUpcomingEventsCount,
    this.upcomingEvents = const [],
    this.nextPayment,
  });

  factory DashboardSummaryModel.fromJson(Map<String, dynamic> json) {
    final rawPoints = json['gradeEvolutionPoints'];
    final parsedPoints = rawPoints is List
        ? rawPoints
              .whereType<Map>()
              .map(
                (item) => DashboardGradePointModel.fromJson(
                  Map<String, dynamic>.from(item),
                ),
              )
              .toList()
        : <DashboardGradePointModel>[];

    final rawEvents = json['upcomingEvents'];
    final parsedEvents = rawEvents is List
        ? rawEvents
              .whereType<Map>()
              .map(
                (item) => DashboardUpcomingEventModel.fromJson(
                  Map<String, dynamic>.from(item),
                ),
              )
              .toList()
        : <DashboardUpcomingEventModel>[];

    final rawNextPayment = json['nextPayment'];
    final parsedNextPayment = rawNextPayment is Map
        ? DashboardNextPaymentModel.fromJson(
            Map<String, dynamic>.from(rawNextPayment),
          )
        : null;

    return DashboardSummaryModel(
      greetingName: json['greetingName']?.toString(),
      greetingSubtitle: json['greetingSubtitle']?.toString(),
      currentSemesterLabel: json['currentSemesterLabel']?.toString(),
      currentSemesterCaption: json['currentSemesterCaption']?.toString(),
      averageLabel: json['averageLabel']?.toString(),
      averageScaleLabel: json['averageScaleLabel']?.toString(),
      performanceBadgeLabel: json['performanceBadgeLabel']?.toString(),
      performanceBadgeColorHex: json['performanceBadgeColorHex']?.toString(),
      performanceBadgeBackgroundHex:
          json['performanceBadgeBackgroundHex']?.toString(),
      trendLabel: json['trendLabel']?.toString(),
      trendColorHex: json['trendColorHex']?.toString(),
      trendBackgroundHex: json['trendBackgroundHex']?.toString(),
      progressRatio: (json['progressRatio'] as num?)?.toDouble(),
      progressLabel: json['progressLabel']?.toString(),
      progressColorHex: json['progressColorHex']?.toString(),
      insightMessage: json['insightMessage']?.toString(),
      activeDisciplinesBadge: json['activeDisciplinesBadge']?.toString(),
      activeDisciplinesBadgeColorHex:
          json['activeDisciplinesBadgeColorHex']?.toString(),
      activeDisciplinesBadgeBackgroundHex:
          json['activeDisciplinesBadgeBackgroundHex']?.toString(),
      activeDisciplinesValue: json['activeDisciplinesValue']?.toString(),
      activeDisciplinesSubtitle: json['activeDisciplinesSubtitle']?.toString(),
      approvalRateBadge: json['approvalRateBadge']?.toString(),
      approvalRateBadgeColorHex: json['approvalRateBadgeColorHex']?.toString(),
      approvalRateBadgeBackgroundHex:
          json['approvalRateBadgeBackgroundHex']?.toString(),
      approvalRateValue: json['approvalRateValue']?.toString(),
      approvalRateSubtitle: json['approvalRateSubtitle']?.toString(),
      approvalRateSubtitleColorHex:
          json['approvalRateSubtitleColorHex']?.toString(),
      gradeEvolutionSubtitle: json['gradeEvolutionSubtitle']?.toString(),
      gradeEvolutionAverageLabel:
          json['gradeEvolutionAverageLabel']?.toString(),
      gradeEvolutionPoints: parsedPoints,
      gradeEvolutionMinLineRatio:
          (json['gradeEvolutionMinLineRatio'] as num?)?.toDouble(),
      gradeEvolutionLastGradeLabel:
          json['gradeEvolutionLastGradeLabel']?.toString(),
      gradeEvolutionLastGradeDateLabel:
          json['gradeEvolutionLastGradeDateLabel']?.toString(),
      gradeEvolutionMinPassingLabel:
          json['gradeEvolutionMinPassingLabel']?.toString(),
      gradeEvolutionLineColorHex:
          json['gradeEvolutionLineColorHex']?.toString(),
      upcomingEventsCount: (json['upcomingEventsCount'] as num?)?.toInt(),
      totalUpcomingEventsCount:
          (json['totalUpcomingEventsCount'] as num?)?.toInt(),
      upcomingEvents: parsedEvents,
      nextPayment: parsedNextPayment,
    );
  }

  DashboardSummaryEntity toEntity() {
    return DashboardSummaryEntity(
      greetingName: greetingName,
      greetingSubtitle: greetingSubtitle,
      currentSemesterLabel: currentSemesterLabel,
      currentSemesterCaption: currentSemesterCaption,
      averageLabel: averageLabel,
      averageScaleLabel: averageScaleLabel,
      performanceBadgeLabel: performanceBadgeLabel,
      performanceBadgeColorHex: performanceBadgeColorHex,
      performanceBadgeBackgroundHex: performanceBadgeBackgroundHex,
      trendLabel: trendLabel,
      trendColorHex: trendColorHex,
      trendBackgroundHex: trendBackgroundHex,
      progressRatio: progressRatio,
      progressLabel: progressLabel,
      progressColorHex: progressColorHex,
      insightMessage: insightMessage,
      activeDisciplinesBadge: activeDisciplinesBadge,
      activeDisciplinesBadgeColorHex: activeDisciplinesBadgeColorHex,
      activeDisciplinesBadgeBackgroundHex: activeDisciplinesBadgeBackgroundHex,
      activeDisciplinesValue: activeDisciplinesValue,
      activeDisciplinesSubtitle: activeDisciplinesSubtitle,
      approvalRateBadge: approvalRateBadge,
      approvalRateBadgeColorHex: approvalRateBadgeColorHex,
      approvalRateBadgeBackgroundHex: approvalRateBadgeBackgroundHex,
      approvalRateValue: approvalRateValue,
      approvalRateSubtitle: approvalRateSubtitle,
      approvalRateSubtitleColorHex: approvalRateSubtitleColorHex,
      gradeEvolutionSubtitle: gradeEvolutionSubtitle,
      gradeEvolutionAverageLabel: gradeEvolutionAverageLabel,
      gradeEvolutionPoints:
          gradeEvolutionPoints.map((p) => p.toEntity()).toList(),
      gradeEvolutionMinLineRatio: gradeEvolutionMinLineRatio,
      gradeEvolutionLastGradeLabel: gradeEvolutionLastGradeLabel,
      gradeEvolutionLastGradeDateLabel: gradeEvolutionLastGradeDateLabel,
      gradeEvolutionMinPassingLabel: gradeEvolutionMinPassingLabel,
      gradeEvolutionLineColorHex: gradeEvolutionLineColorHex,
      upcomingEventsCount: upcomingEventsCount,
      totalUpcomingEventsCount: totalUpcomingEventsCount,
      upcomingEvents: upcomingEvents.map((e) => e.toEntity()).toList(),
      nextPayment: nextPayment?.toEntity(),
    );
  }
}
