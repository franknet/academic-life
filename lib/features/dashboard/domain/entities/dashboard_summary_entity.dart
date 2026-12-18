import 'package:equatable/equatable.dart';

class DashboardGradePointEntity extends Equatable {
  final String label;
  final String? valueLabel;
  final double? normalizedRatio;
  final String? colorHex;

  const DashboardGradePointEntity({
    required this.label,
    this.valueLabel,
    this.normalizedRatio,
    this.colorHex,
  });

  @override
  List<Object?> get props => [label, valueLabel, normalizedRatio, colorHex];
}

class DashboardUpcomingEventEntity extends Equatable {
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

  const DashboardUpcomingEventEntity({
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

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    categoryLabel,
    metaBadgeLabel,
    dateTimeLabel,
    locationLabel,
    iconKey,
    badgeColorHex,
    badgeBackgroundHex,
    badgeBorderHex,
    metaColorHex,
    metaBackgroundHex,
  ];
}

class DashboardNextPaymentEntity extends Equatable {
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

  const DashboardNextPaymentEntity({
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

  @override
  List<Object?> get props => [
    id,
    referenceLabel,
    dueBadgeLabel,
    dueBadgeColorHex,
    dueBadgeBackgroundHex,
    formattedValue,
    dueDateLabel,
    courseLabel,
    savingsMessage,
    punctualityValueLabel,
    savingsColorHex,
    savingsBackgroundHex,
    paymentCode,
  ];
}

class DashboardSummaryEntity extends Equatable {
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
  final List<DashboardGradePointEntity> gradeEvolutionPoints;
  final double? gradeEvolutionMinLineRatio;
  final String? gradeEvolutionLastGradeLabel;
  final String? gradeEvolutionLastGradeDateLabel;
  final String? gradeEvolutionMinPassingLabel;
  final String? gradeEvolutionLineColorHex;
  final int? upcomingEventsCount;
  final int? totalUpcomingEventsCount;
  final List<DashboardUpcomingEventEntity> upcomingEvents;
  final DashboardNextPaymentEntity? nextPayment;

  const DashboardSummaryEntity({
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

  bool get hasData =>
      (averageLabel?.isNotEmpty ?? false) ||
      (activeDisciplinesValue?.isNotEmpty ?? false) ||
      (approvalRateValue?.isNotEmpty ?? false) ||
      gradeEvolutionPoints.isNotEmpty ||
      upcomingEvents.isNotEmpty ||
      nextPayment != null;

  @override
  List<Object?> get props => [
    greetingName,
    greetingSubtitle,
    currentSemesterLabel,
    currentSemesterCaption,
    averageLabel,
    averageScaleLabel,
    performanceBadgeLabel,
    performanceBadgeColorHex,
    performanceBadgeBackgroundHex,
    trendLabel,
    trendColorHex,
    trendBackgroundHex,
    progressRatio,
    progressLabel,
    progressColorHex,
    insightMessage,
    activeDisciplinesBadge,
    activeDisciplinesBadgeColorHex,
    activeDisciplinesBadgeBackgroundHex,
    activeDisciplinesValue,
    activeDisciplinesSubtitle,
    approvalRateBadge,
    approvalRateBadgeColorHex,
    approvalRateBadgeBackgroundHex,
    approvalRateValue,
    approvalRateSubtitle,
    approvalRateSubtitleColorHex,
    gradeEvolutionSubtitle,
    gradeEvolutionAverageLabel,
    gradeEvolutionPoints,
    gradeEvolutionMinLineRatio,
    gradeEvolutionLastGradeLabel,
    gradeEvolutionLastGradeDateLabel,
    gradeEvolutionMinPassingLabel,
    gradeEvolutionLineColorHex,
    upcomingEventsCount,
    totalUpcomingEventsCount,
    upcomingEvents,
    nextPayment,
  ];
}
