import 'dart:async';

import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/domain/usecases/get_disciplines_use_case.dart';
import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/finance/domain/usecases/watch_payments_use_case.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_exception.dart';
import 'package:academic_life/features/schedule/domain/usecases/add_schedule_event_use_case.dart';
import 'package:academic_life/features/schedule/domain/usecases/delete_schedule_event_use_case.dart';
import 'package:academic_life/features/schedule/domain/usecases/update_schedule_event_use_case.dart';
import 'package:academic_life/features/schedule/presentation/bloc/event_form/schedule_event_form_event.dart';
import 'package:academic_life/features/schedule/presentation/bloc/event_form/schedule_event_form_params.dart';
import 'package:academic_life/features/schedule/presentation/bloc/event_form/schedule_event_form_state.dart';
import 'package:academic_life/features/schedule/presentation/l10n/schedule_error_localizer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ScheduleEventFormBloc
    extends Bloc<ScheduleEventFormEvent, ScheduleEventFormState> {
  final AddScheduleEventUseCase addScheduleEventUseCase;
  final UpdateScheduleEventUseCase updateScheduleEventUseCase;
  final DeleteScheduleEventUseCase deleteScheduleEventUseCase;
  final GetDisciplinesUseCase getDisciplinesUseCase;
  final WatchPaymentsUseCase watchPaymentsUseCase;

  StreamSubscription<List<DisciplineEntity>>? _disciplinesSub;
  StreamSubscription<List<PaymentEntity>>? _paymentsSub;

  ScheduleEventFormBloc({
    required this.addScheduleEventUseCase,
    required this.updateScheduleEventUseCase,
    required this.deleteScheduleEventUseCase,
    required this.getDisciplinesUseCase,
    required this.watchPaymentsUseCase,
    ScheduleEventFormParams? params,
  }) : super(_initialState(params)) {
    on<ScheduleEventFormInitializedEvent>(_onInitialized);
    on<ScheduleEventFormDisciplinesUpdatedEvent>(_onDisciplinesUpdated);
    on<ScheduleEventFormPaymentsUpdatedEvent>(_onPaymentsUpdated);
    on<ScheduleEventFormTitleChangedEvent>(_onTitleChanged);
    on<ScheduleEventFormDescriptionChangedEvent>(_onDescriptionChanged);
    on<ScheduleEventFormStartAtChangedEvent>(_onStartAtChanged);
    on<ScheduleEventFormEndAtChangedEvent>(_onEndAtChanged);
    on<ScheduleEventFormLinkTypeChangedEvent>(_onLinkTypeChanged);
    on<ScheduleEventFormLinkedDisciplineChangedEvent>(
      _onLinkedDisciplineChanged,
    );
    on<ScheduleEventFormLinkedPaymentChangedEvent>(_onLinkedPaymentChanged);
    on<ScheduleEventFormSubmittedEvent>(_onSubmitted);
    on<ScheduleEventFormDeletedEvent>(_onDeleted);
    on<ScheduleEventFormFeedbackClearedEvent>(_onFeedbackCleared);
  }

  static ScheduleEventFormState _initialState(ScheduleEventFormParams? params) {
    final existing = params?.initialEvent;
    if (existing != null) {
      return ScheduleEventFormState(
        status: ScheduleEventFormStatus.ready,
        editingId: existing.id,
        editingUserId: existing.userId,
        title: existing.title,
        description: existing.description ?? '',
        startAt: existing.startAt,
        endAt: existing.endAt,
        linkType: existing.linkType,
        linkedDisciplineId: existing.linkedDisciplineId,
        linkedPaymentId: existing.linkedPaymentId,
      );
    }

    final base = params?.initialDate;
    final datePrefix = base != null ? _formatDateIsoPrefix(base) : '';
    return ScheduleEventFormState(
      status: ScheduleEventFormStatus.ready,
      startAt: datePrefix.isNotEmpty ? '${datePrefix}T08:00' : '',
      endAt: datePrefix.isNotEmpty ? '${datePrefix}T09:00' : '',
    );
  }

  static String _formatDateIsoPrefix(DateTime d) {
    final yyyy = d.year.toString().padLeft(4, '0');
    final mm = d.month.toString().padLeft(2, '0');
    final dd = d.day.toString().padLeft(2, '0');
    return '$yyyy-$mm-$dd';
  }

  Future<void> _onInitialized(
    ScheduleEventFormInitializedEvent event,
    Emitter<ScheduleEventFormState> emit,
  ) async {
    emit(state.copyWith(status: ScheduleEventFormStatus.ready, clearError: true));

    await _disciplinesSub?.cancel();
    await _paymentsSub?.cancel();

    _disciplinesSub = getDisciplinesUseCase().listen(
      (disciplines) =>
          add(ScheduleEventFormDisciplinesUpdatedEvent(disciplines)),
      onError: (_) {},
    );

    _paymentsSub = watchPaymentsUseCase().listen(
      (payments) => add(ScheduleEventFormPaymentsUpdatedEvent(payments)),
      onError: (_) {},
    );
  }

  void _onDisciplinesUpdated(
    ScheduleEventFormDisciplinesUpdatedEvent event,
    Emitter<ScheduleEventFormState> emit,
  ) {
    emit(state.copyWith(disciplines: event.disciplines));
  }

  void _onPaymentsUpdated(
    ScheduleEventFormPaymentsUpdatedEvent event,
    Emitter<ScheduleEventFormState> emit,
  ) {
    emit(state.copyWith(payments: event.payments));
  }

  void _onTitleChanged(
    ScheduleEventFormTitleChangedEvent event,
    Emitter<ScheduleEventFormState> emit,
  ) {
    emit(state.copyWith(title: event.title));
  }

  void _onDescriptionChanged(
    ScheduleEventFormDescriptionChangedEvent event,
    Emitter<ScheduleEventFormState> emit,
  ) {
    emit(state.copyWith(description: event.description));
  }

  void _onStartAtChanged(
    ScheduleEventFormStartAtChangedEvent event,
    Emitter<ScheduleEventFormState> emit,
  ) {
    emit(state.copyWith(startAt: event.startAt));
  }

  void _onEndAtChanged(
    ScheduleEventFormEndAtChangedEvent event,
    Emitter<ScheduleEventFormState> emit,
  ) {
    emit(state.copyWith(endAt: event.endAt));
  }

  void _onLinkTypeChanged(
    ScheduleEventFormLinkTypeChangedEvent event,
    Emitter<ScheduleEventFormState> emit,
  ) {
    emit(
      state.copyWith(
        linkType: event.linkType,
        clearLinkedDisciplineId:
            event.linkType != ScheduleEventLinkType.discipline,
        clearLinkedPaymentId: event.linkType != ScheduleEventLinkType.payment,
      ),
    );
  }

  void _onLinkedDisciplineChanged(
    ScheduleEventFormLinkedDisciplineChangedEvent event,
    Emitter<ScheduleEventFormState> emit,
  ) {
    emit(
      state.copyWith(
        linkedDisciplineId: event.disciplineId,
        clearLinkedDisciplineId: event.disciplineId == null,
      ),
    );
  }

  void _onLinkedPaymentChanged(
    ScheduleEventFormLinkedPaymentChangedEvent event,
    Emitter<ScheduleEventFormState> emit,
  ) {
    emit(
      state.copyWith(
        linkedPaymentId: event.paymentId,
        clearLinkedPaymentId: event.paymentId == null,
      ),
    );
  }

  Future<void> _onSubmitted(
    ScheduleEventFormSubmittedEvent event,
    Emitter<ScheduleEventFormState> emit,
  ) async {
    emit(
      state.copyWith(
        status: ScheduleEventFormStatus.submitting,
        clearError: true,
        clearFeedback: true,
      ),
    );

    final description = state.description.trim();
    final payload = ScheduleEventEntity(
      id: state.editingId,
      userId: state.editingUserId,
      title: state.title.trim(),
      description: description.isEmpty ? null : description,
      startAt: state.startAt.trim(),
      endAt: state.endAt.trim(),
      linkType: state.linkType,
      linkedDisciplineId: state.linkType == ScheduleEventLinkType.discipline
          ? state.linkedDisciplineId
          : null,
      linkedPaymentId: state.linkType == ScheduleEventLinkType.payment
          ? state.linkedPaymentId
          : null,
    );

    try {
      if (state.isEditing) {
        await updateScheduleEventUseCase(payload);
        emit(
          state.copyWith(
            status: ScheduleEventFormStatus.saved,
            feedback: ScheduleUiFeedback.updated,
          ),
        );
      } else {
        await addScheduleEventUseCase(payload);
        emit(
          state.copyWith(
            status: ScheduleEventFormStatus.saved,
            feedback: ScheduleUiFeedback.added,
          ),
        );
      }
    } on ScheduleException catch (e) {
      emit(
        state.copyWith(
          status: ScheduleEventFormStatus.error,
          error: ScheduleUiError.fromException(e.type),
          errorMessage: e.message,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ScheduleEventFormStatus.error,
          error: state.isEditing
              ? ScheduleUiError.updateFailed
              : ScheduleUiError.saveFailed,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onDeleted(
    ScheduleEventFormDeletedEvent event,
    Emitter<ScheduleEventFormState> emit,
  ) async {
    final id = state.editingId;
    if (id == null || id.isEmpty) {
      emit(
        state.copyWith(
          status: ScheduleEventFormStatus.error,
          error: ScheduleUiError.deleteFailed,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        status: ScheduleEventFormStatus.submitting,
        clearError: true,
        clearFeedback: true,
      ),
    );

    try {
      await deleteScheduleEventUseCase(id);
      emit(
        state.copyWith(
          status: ScheduleEventFormStatus.deleted,
          feedback: ScheduleUiFeedback.deleted,
        ),
      );
    } on ScheduleException catch (e) {
      emit(
        state.copyWith(
          status: ScheduleEventFormStatus.error,
          error: ScheduleUiError.fromException(e.type),
          errorMessage: e.message,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ScheduleEventFormStatus.error,
          error: ScheduleUiError.deleteFailed,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void _onFeedbackCleared(
    ScheduleEventFormFeedbackClearedEvent event,
    Emitter<ScheduleEventFormState> emit,
  ) {
    emit(
      state.copyWith(
        status: ScheduleEventFormStatus.ready,
        clearError: true,
        clearFeedback: true,
      ),
    );
  }

  @override
  Future<void> close() async {
    await _disciplinesSub?.cancel();
    await _paymentsSub?.cancel();
    return super.close();
  }
}
