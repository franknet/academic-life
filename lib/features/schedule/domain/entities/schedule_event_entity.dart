import 'package:equatable/equatable.dart';

enum ScheduleViewMode { month, week, day }

enum ScheduleEventLinkType { none, discipline, payment }

class ScheduleEventEntity extends Equatable {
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

  const ScheduleEventEntity({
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

  DateTime? get parsedStartDate => DateTime.tryParse(startAt);

  DateTime? get parsedEndDate => DateTime.tryParse(endAt);

  ScheduleEventEntity copyWith({
    String? id,
    String? userId,
    String? title,
    String? description,
    String? startAt,
    String? endAt,
    ScheduleEventLinkType? linkType,
    String? linkedDisciplineId,
    bool clearLinkedDisciplineId = false,
    String? linkedPaymentId,
    bool clearLinkedPaymentId = false,
    String? category,
    String? categoryLabel,
    String? iconKey,
    String? dotColorHex,
    String? badgeColorHex,
    String? badgeBackgroundHex,
    String? badgeBorderHex,
    String? pillColorHex,
    String? pillBackgroundHex,
    String? pillBorderHex,
    String? formattedStartTime,
    String? formattedEndTime,
    String? formattedDateLabel,
    String? subtitle,
    String? validationError,
  }) {
    return ScheduleEventEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      description: description ?? this.description,
      startAt: startAt ?? this.startAt,
      endAt: endAt ?? this.endAt,
      linkType: linkType ?? this.linkType,
      linkedDisciplineId: clearLinkedDisciplineId
          ? null
          : (linkedDisciplineId ?? this.linkedDisciplineId),
      linkedPaymentId: clearLinkedPaymentId
          ? null
          : (linkedPaymentId ?? this.linkedPaymentId),
      category: category ?? this.category,
      categoryLabel: categoryLabel ?? this.categoryLabel,
      iconKey: iconKey ?? this.iconKey,
      dotColorHex: dotColorHex ?? this.dotColorHex,
      badgeColorHex: badgeColorHex ?? this.badgeColorHex,
      badgeBackgroundHex: badgeBackgroundHex ?? this.badgeBackgroundHex,
      badgeBorderHex: badgeBorderHex ?? this.badgeBorderHex,
      pillColorHex: pillColorHex ?? this.pillColorHex,
      pillBackgroundHex: pillBackgroundHex ?? this.pillBackgroundHex,
      pillBorderHex: pillBorderHex ?? this.pillBorderHex,
      formattedStartTime: formattedStartTime ?? this.formattedStartTime,
      formattedEndTime: formattedEndTime ?? this.formattedEndTime,
      formattedDateLabel: formattedDateLabel ?? this.formattedDateLabel,
      subtitle: subtitle ?? this.subtitle,
      validationError: validationError ?? this.validationError,
    );
  }

  @override
  List<Object?> get props => [
    id,
    userId,
    title,
    description,
    startAt,
    endAt,
    linkType,
    linkedDisciplineId,
    linkedPaymentId,
    category,
    categoryLabel,
    iconKey,
    dotColorHex,
    badgeColorHex,
    badgeBackgroundHex,
    badgeBorderHex,
    pillColorHex,
    pillBackgroundHex,
    pillBorderHex,
    formattedStartTime,
    formattedEndTime,
    formattedDateLabel,
    subtitle,
    validationError,
  ];
}
