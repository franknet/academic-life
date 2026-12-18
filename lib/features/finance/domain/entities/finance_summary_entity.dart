import 'package:equatable/equatable.dart';

class FinanceKpiEntity extends Equatable {
  final String? title;
  final String? value;
  final String? subtitle;
  final String? badgeText;
  final String? iconKey;
  final String? iconColorHex;
  final String? iconBackgroundHex;
  final String? badgeColorHex;
  final String? badgeBackgroundHex;
  final String? valueColorHex;
  final double? progressRatio;
  final String? progressColorHex;

  const FinanceKpiEntity({
    this.title,
    this.value,
    this.subtitle,
    this.badgeText,
    this.iconKey,
    this.iconColorHex,
    this.iconBackgroundHex,
    this.badgeColorHex,
    this.badgeBackgroundHex,
    this.valueColorHex,
    this.progressRatio,
    this.progressColorHex,
  });

  @override
  List<Object?> get props => [
    title,
    value,
    subtitle,
    badgeText,
    iconKey,
    iconColorHex,
    iconBackgroundHex,
    badgeColorHex,
    badgeBackgroundHex,
    valueColorHex,
    progressRatio,
    progressColorHex,
  ];
}

class FinanceFilterOptionEntity extends Equatable {
  final String key;
  final String label;
  final int? count;
  final String? dotColorHex;
  final String? borderColorHex;
  final String? textColorHex;

  const FinanceFilterOptionEntity({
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

class FinanceSummaryEntity extends Equatable {
  final FinanceKpiEntity? totalPaidKpi;
  final FinanceKpiEntity? totalOpenKpi;
  final FinanceKpiEntity? nextDueKpi;
  final FinanceKpiEntity? billsProgressKpi;
  final List<FinanceFilterOptionEntity> filters;
  final String? currentSemesterLabel;

  const FinanceSummaryEntity({
    this.totalPaidKpi,
    this.totalOpenKpi,
    this.nextDueKpi,
    this.billsProgressKpi,
    this.filters = const [],
    this.currentSemesterLabel,
  });

  @override
  List<Object?> get props => [
    totalPaidKpi,
    totalOpenKpi,
    nextDueKpi,
    billsProgressKpi,
    filters,
    currentSemesterLabel,
  ];
}
