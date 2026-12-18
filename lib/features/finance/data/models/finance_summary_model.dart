import 'package:academic_life/features/finance/domain/entities/finance_summary_entity.dart';

class FinanceKpiModel {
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

  const FinanceKpiModel({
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

  factory FinanceKpiModel.fromJson(Map<String, dynamic> json) {
    return FinanceKpiModel(
      title: json['title']?.toString(),
      value: json['value']?.toString(),
      subtitle: json['subtitle']?.toString(),
      badgeText: json['badgeText']?.toString(),
      iconKey: json['iconKey']?.toString(),
      iconColorHex: json['iconColorHex']?.toString(),
      iconBackgroundHex: json['iconBackgroundHex']?.toString(),
      badgeColorHex: json['badgeColorHex']?.toString(),
      badgeBackgroundHex: json['badgeBackgroundHex']?.toString(),
      valueColorHex: json['valueColorHex']?.toString(),
      progressRatio: (json['progressRatio'] as num?)?.toDouble(),
      progressColorHex: json['progressColorHex']?.toString(),
    );
  }

  FinanceKpiEntity toEntity() {
    return FinanceKpiEntity(
      title: title,
      value: value,
      subtitle: subtitle,
      badgeText: badgeText,
      iconKey: iconKey,
      iconColorHex: iconColorHex,
      iconBackgroundHex: iconBackgroundHex,
      badgeColorHex: badgeColorHex,
      badgeBackgroundHex: badgeBackgroundHex,
      valueColorHex: valueColorHex,
      progressRatio: progressRatio,
      progressColorHex: progressColorHex,
    );
  }
}

class FinanceFilterOptionModel {
  final String key;
  final String label;
  final int? count;
  final String? dotColorHex;
  final String? borderColorHex;
  final String? textColorHex;

  const FinanceFilterOptionModel({
    required this.key,
    required this.label,
    this.count,
    this.dotColorHex,
    this.borderColorHex,
    this.textColorHex,
  });

  factory FinanceFilterOptionModel.fromJson(Map<String, dynamic> json) {
    return FinanceFilterOptionModel(
      key: json['key']?.toString() ?? '',
      label: json['label']?.toString() ?? '',
      count: (json['count'] as num?)?.toInt(),
      dotColorHex: json['dotColorHex']?.toString(),
      borderColorHex: json['borderColorHex']?.toString(),
      textColorHex: json['textColorHex']?.toString(),
    );
  }

  FinanceFilterOptionEntity toEntity() {
    return FinanceFilterOptionEntity(
      key: key,
      label: label,
      count: count,
      dotColorHex: dotColorHex,
      borderColorHex: borderColorHex,
      textColorHex: textColorHex,
    );
  }
}

class FinanceSummaryModel {
  final FinanceKpiModel? totalPaidKpi;
  final FinanceKpiModel? totalOpenKpi;
  final FinanceKpiModel? nextDueKpi;
  final FinanceKpiModel? billsProgressKpi;
  final List<FinanceFilterOptionModel> filters;
  final String? currentSemesterLabel;

  const FinanceSummaryModel({
    this.totalPaidKpi,
    this.totalOpenKpi,
    this.nextDueKpi,
    this.billsProgressKpi,
    this.filters = const [],
    this.currentSemesterLabel,
  });

  factory FinanceSummaryModel.fromJson(Map<String, dynamic> json) {
    final rawFilters = json['filters'];
    final parsedFilters = rawFilters is List
        ? rawFilters
              .whereType<Map>()
              .map(
                (item) => FinanceFilterOptionModel.fromJson(
                  Map<String, dynamic>.from(item),
                ),
              )
              .toList()
        : <FinanceFilterOptionModel>[];

    return FinanceSummaryModel(
      totalPaidKpi: _parseKpi(json['totalPaidKpi']),
      totalOpenKpi: _parseKpi(json['totalOpenKpi']),
      nextDueKpi: _parseKpi(json['nextDueKpi']),
      billsProgressKpi: _parseKpi(json['billsProgressKpi']),
      filters: parsedFilters,
      currentSemesterLabel: json['currentSemesterLabel']?.toString(),
    );
  }

  static FinanceKpiModel? _parseKpi(dynamic raw) {
    if (raw is Map) {
      return FinanceKpiModel.fromJson(Map<String, dynamic>.from(raw));
    }
    return null;
  }

  FinanceSummaryEntity toEntity() {
    return FinanceSummaryEntity(
      totalPaidKpi: totalPaidKpi?.toEntity(),
      totalOpenKpi: totalOpenKpi?.toEntity(),
      nextDueKpi: nextDueKpi?.toEntity(),
      billsProgressKpi: billsProgressKpi?.toEntity(),
      filters: filters.map((f) => f.toEntity()).toList(),
      currentSemesterLabel: currentSemesterLabel,
    );
  }
}
