import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';
import 'package:equatable/equatable.dart';

abstract class ScheduleEventFormEvent extends Equatable {
  const ScheduleEventFormEvent();

  @override
  List<Object?> get props => [];
}

class ScheduleEventFormInitializedEvent extends ScheduleEventFormEvent {
  const ScheduleEventFormInitializedEvent();
}

class ScheduleEventFormDisciplinesUpdatedEvent extends ScheduleEventFormEvent {
  final List<DisciplineEntity> disciplines;

  const ScheduleEventFormDisciplinesUpdatedEvent(this.disciplines);

  @override
  List<Object?> get props => [disciplines];
}

class ScheduleEventFormPaymentsUpdatedEvent extends ScheduleEventFormEvent {
  final List<PaymentEntity> payments;

  const ScheduleEventFormPaymentsUpdatedEvent(this.payments);

  @override
  List<Object?> get props => [payments];
}

class ScheduleEventFormTitleChangedEvent extends ScheduleEventFormEvent {
  final String title;

  const ScheduleEventFormTitleChangedEvent(this.title);

  @override
  List<Object?> get props => [title];
}

class ScheduleEventFormDescriptionChangedEvent extends ScheduleEventFormEvent {
  final String description;

  const ScheduleEventFormDescriptionChangedEvent(this.description);

  @override
  List<Object?> get props => [description];
}

class ScheduleEventFormStartAtChangedEvent extends ScheduleEventFormEvent {
  final String startAt;

  const ScheduleEventFormStartAtChangedEvent(this.startAt);

  @override
  List<Object?> get props => [startAt];
}

class ScheduleEventFormEndAtChangedEvent extends ScheduleEventFormEvent {
  final String endAt;

  const ScheduleEventFormEndAtChangedEvent(this.endAt);

  @override
  List<Object?> get props => [endAt];
}

class ScheduleEventFormLinkTypeChangedEvent extends ScheduleEventFormEvent {
  final ScheduleEventLinkType linkType;

  const ScheduleEventFormLinkTypeChangedEvent(this.linkType);

  @override
  List<Object?> get props => [linkType];
}

class ScheduleEventFormLinkedDisciplineChangedEvent
    extends ScheduleEventFormEvent {
  final String? disciplineId;

  const ScheduleEventFormLinkedDisciplineChangedEvent(this.disciplineId);

  @override
  List<Object?> get props => [disciplineId];
}

class ScheduleEventFormLinkedPaymentChangedEvent
    extends ScheduleEventFormEvent {
  final String? paymentId;

  const ScheduleEventFormLinkedPaymentChangedEvent(this.paymentId);

  @override
  List<Object?> get props => [paymentId];
}

class ScheduleEventFormSubmittedEvent extends ScheduleEventFormEvent {
  const ScheduleEventFormSubmittedEvent();
}

class ScheduleEventFormDeletedEvent extends ScheduleEventFormEvent {
  const ScheduleEventFormDeletedEvent();
}

class ScheduleEventFormFeedbackClearedEvent extends ScheduleEventFormEvent {
  const ScheduleEventFormFeedbackClearedEvent();
}
