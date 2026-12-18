import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';

class ScheduleEventModel {
  final String? id;
  final String userId;
  final String title;
  final String? description;
  final String startAt;
  final String endAt;
  final ScheduleEventLinkType linkType;
  final String? linkedDisciplineId;
  final String? linkedPaymentId;

  // Server-computed display & styling fields
  final String? category;
  final String? categoryLabel;
  final String? iconKey;
  final String? dotColorHex;
  final String? badgeColorHex;
  final String? badgeBackgroundHex;
  final String? badgeBorderHex;
  final String? pillColorHex;
  final String? pillBackgroundHex;
  final String? pillBorderHex;
  final String? formattedStartTime;
  final String? formattedEndTime;
  final String? formattedDateLabel;
  final String? subtitle;
  final String? validationError;

  const ScheduleEventModel({
    this.id,
    this.userId = '',
    required this.title,
    this.description,
    required this.startAt,
    required this.endAt,
    this.linkType = ScheduleEventLinkType.none,
    this.linkedDisciplineId,
    this.linkedPaymentId,
    this.category,
    this.categoryLabel,
    this.iconKey,
    this.dotColorHex,
    this.badgeColorHex,
    this.badgeBackgroundHex,
    this.badgeBorderHex,
    this.pillColorHex,
    this.pillBackgroundHex,
    this.pillBorderHex,
    this.formattedStartTime,
    this.formattedEndTime,
    this.formattedDateLabel,
    this.subtitle,
    this.validationError,
  });

  static ScheduleEventLinkType _parseLinkType(String? raw) => switch (raw) {
    'discipline' => ScheduleEventLinkType.discipline,
    'payment' => ScheduleEventLinkType.payment,
    _ => ScheduleEventLinkType.none,
  };

  factory ScheduleEventModel.fromJson(Map<String, dynamic> json) {
    return ScheduleEventModel(
      id: json['id']?.toString(),
      userId: (json['uid'] ?? json['userId'])?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString(),
      startAt: json['startAt']?.toString() ?? '',
      endAt: json['endAt']?.toString() ?? '',
      linkType: _parseLinkType(json['linkType']?.toString()),
      linkedDisciplineId: json['linkedDisciplineId']?.toString(),
      linkedPaymentId: json['linkedPaymentId']?.toString(),
      category: json['category']?.toString(),
      categoryLabel: json['categoryLabel']?.toString(),
      iconKey: json['iconKey']?.toString(),
      dotColorHex: json['dotColorHex']?.toString(),
      badgeColorHex: json['badgeColorHex']?.toString(),
      badgeBackgroundHex: json['badgeBackgroundHex']?.toString(),
      badgeBorderHex: json['badgeBorderHex']?.toString(),
      pillColorHex: json['pillColorHex']?.toString(),
      pillBackgroundHex: json['pillBackgroundHex']?.toString(),
      pillBorderHex: json['pillBorderHex']?.toString(),
      formattedStartTime: json['formattedStartTime']?.toString(),
      formattedEndTime: json['formattedEndTime']?.toString(),
      formattedDateLabel: json['formattedDateLabel']?.toString(),
      subtitle: json['subtitle']?.toString(),
      validationError: json['validationError']?.toString(),
    );
  }

  factory ScheduleEventModel.fromEntity(ScheduleEventEntity entity) {
    return ScheduleEventModel(
      id: entity.id,
      userId: entity.userId,
      title: entity.title,
      description: entity.description,
      startAt: entity.startAt,
      endAt: entity.endAt,
      linkType: entity.linkType,
      linkedDisciplineId: entity.linkedDisciplineId,
      linkedPaymentId: entity.linkedPaymentId,
      category: entity.category,
      categoryLabel: entity.categoryLabel,
      iconKey: entity.iconKey,
      dotColorHex: entity.dotColorHex,
      badgeColorHex: entity.badgeColorHex,
      badgeBackgroundHex: entity.badgeBackgroundHex,
      badgeBorderHex: entity.badgeBorderHex,
      pillColorHex: entity.pillColorHex,
      pillBackgroundHex: entity.pillBackgroundHex,
      pillBorderHex: entity.pillBorderHex,
      formattedStartTime: entity.formattedStartTime,
      formattedEndTime: entity.formattedEndTime,
      formattedDateLabel: entity.formattedDateLabel,
      subtitle: entity.subtitle,
      validationError: entity.validationError,
    );
  }

  ScheduleEventEntity toEntity() {
    return ScheduleEventEntity(
      id: id,
      userId: userId,
      title: title,
      description: description,
      startAt: startAt,
      endAt: endAt,
      linkType: linkType,
      linkedDisciplineId: linkedDisciplineId,
      linkedPaymentId: linkedPaymentId,
      category: category,
      categoryLabel: categoryLabel,
      iconKey: iconKey,
      dotColorHex: dotColorHex,
      badgeColorHex: badgeColorHex,
      badgeBackgroundHex: badgeBackgroundHex,
      badgeBorderHex: badgeBorderHex,
      pillColorHex: pillColorHex,
      pillBackgroundHex: pillBackgroundHex,
      pillBorderHex: pillBorderHex,
      formattedStartTime: formattedStartTime,
      formattedEndTime: formattedEndTime,
      formattedDateLabel: formattedDateLabel,
      subtitle: subtitle,
      validationError: validationError,
    );
  }

  ScheduleEventModel copyWith({
    String? id,
    String? userId,
    String? title,
    String? description,
    String? startAt,
    String? endAt,
    ScheduleEventLinkType? linkType,
    String? linkedDisciplineId,
    String? linkedPaymentId,
  }) {
    return ScheduleEventModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      description: description ?? this.description,
      startAt: startAt ?? this.startAt,
      endAt: endAt ?? this.endAt,
      linkType: linkType ?? this.linkType,
      linkedDisciplineId: linkedDisciplineId ?? this.linkedDisciplineId,
      linkedPaymentId: linkedPaymentId ?? this.linkedPaymentId,
      category: category,
      categoryLabel: categoryLabel,
      iconKey: iconKey,
      dotColorHex: dotColorHex,
      badgeColorHex: badgeColorHex,
      badgeBackgroundHex: badgeBackgroundHex,
      badgeBorderHex: badgeBorderHex,
      pillColorHex: pillColorHex,
      pillBackgroundHex: pillBackgroundHex,
      pillBorderHex: pillBorderHex,
      formattedStartTime: formattedStartTime,
      formattedEndTime: formattedEndTime,
      formattedDateLabel: formattedDateLabel,
      subtitle: subtitle,
      validationError: validationError,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': userId,
      'userId': userId,
      'title': title,
      if (description != null) 'description': description,
      'startAt': startAt,
      'endAt': endAt,
      'linkType': linkType.name,
      if (linkedDisciplineId != null) 'linkedDisciplineId': linkedDisciplineId,
      if (linkedPaymentId != null) 'linkedPaymentId': linkedPaymentId,
      'updatedAt': DateTime.now().toUtc().toIso8601String(),
    };
  }
}
