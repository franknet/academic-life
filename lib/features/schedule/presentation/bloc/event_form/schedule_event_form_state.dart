import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';
import 'package:academic_life/features/schedule/presentation/l10n/schedule_error_localizer.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

enum ScheduleEventFormStatus {
  initial,
  ready,
  submitting,
  saved,
  deleted,
  error,
}

@immutable
class ScheduleEventFormState extends Equatable {
  final ScheduleEventFormStatus status;
  final String? editingId;
  final String editingUserId;
  final String title;
  final String description;
  final String startAt;
  final String endAt;
  final ScheduleEventLinkType linkType;
  final String? linkedDisciplineId;
  final String? linkedPaymentId;
  final List<DisciplineEntity> disciplines;
  final List<PaymentEntity> payments;
  final ScheduleUiError? error;
  final String? errorMessage;
  final ScheduleUiFeedback? feedback;

  const ScheduleEventFormState({
    this.status = ScheduleEventFormStatus.initial,
    this.editingId,
    this.editingUserId = '',
    this.title = '',
    this.description = '',
    this.startAt = '',
    this.endAt = '',
    this.linkType = ScheduleEventLinkType.none,
    this.linkedDisciplineId,
    this.linkedPaymentId,
    this.disciplines = const [],
    this.payments = const [],
    this.error,
    this.errorMessage,
    this.feedback,
  });

  bool get isEditing => editingId != null && editingId!.isNotEmpty;

  ScheduleEventFormState copyWith({
    ScheduleEventFormStatus? status,
    String? editingId,
    String? editingUserId,
    String? title,
    String? description,
    String? startAt,
    String? endAt,
    ScheduleEventLinkType? linkType,
    String? linkedDisciplineId,
    bool clearLinkedDisciplineId = false,
    String? linkedPaymentId,
    bool clearLinkedPaymentId = false,
    List<DisciplineEntity>? disciplines,
    List<PaymentEntity>? payments,
    ScheduleUiError? error,
    String? errorMessage,
    bool clearError = false,
    ScheduleUiFeedback? feedback,
    bool clearFeedback = false,
  }) {
    return ScheduleEventFormState(
      status: status ?? this.status,
      editingId: editingId ?? this.editingId,
      editingUserId: editingUserId ?? this.editingUserId,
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
      disciplines: disciplines ?? this.disciplines,
      payments: payments ?? this.payments,
      error: clearError ? null : (error ?? this.error),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      feedback: clearFeedback ? null : (feedback ?? this.feedback),
    );
  }

  @override
  List<Object?> get props => [
    status,
    editingId,
    editingUserId,
    title,
    description,
    startAt,
    endAt,
    linkType,
    linkedDisciplineId,
    linkedPaymentId,
    disciplines,
    payments,
    error,
    errorMessage,
    feedback,
  ];
}
