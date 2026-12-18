import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';
import 'package:academic_life/features/schedule/presentation/bloc/event_form/schedule_event_form_bloc.dart';
import 'package:academic_life/features/schedule/presentation/bloc/event_form/schedule_event_form_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

typedef ScheduleEventFormStatusSelector =
    BlocSelector<
      ScheduleEventFormBloc,
      ScheduleEventFormState,
      ScheduleEventFormStatus
    >;

typedef ScheduleEventFormLinkTypeSelector =
    BlocSelector<
      ScheduleEventFormBloc,
      ScheduleEventFormState,
      ScheduleEventLinkType
    >;

typedef ScheduleEventFormDisciplinesSelector =
    BlocSelector<
      ScheduleEventFormBloc,
      ScheduleEventFormState,
      List<DisciplineEntity>
    >;

typedef ScheduleEventFormPaymentsSelector =
    BlocSelector<
      ScheduleEventFormBloc,
      ScheduleEventFormState,
      List<PaymentEntity>
    >;
