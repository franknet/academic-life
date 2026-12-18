import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_summary_entity.dart';
import 'package:academic_life/features/schedule/presentation/bloc/schedule/schedule_bloc.dart';
import 'package:academic_life/features/schedule/presentation/bloc/schedule/schedule_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

typedef ScheduleStatusSelector =
    BlocSelector<ScheduleBloc, ScheduleState, SchedulePageStatus>;

typedef ScheduleViewModeSelector =
    BlocSelector<ScheduleBloc, ScheduleState, ScheduleViewMode>;

typedef ScheduleSelectedDateSelector =
    BlocSelector<ScheduleBloc, ScheduleState, DateTime>;

typedef ScheduleEventsSelector =
    BlocSelector<ScheduleBloc, ScheduleState, List<ScheduleEventEntity>>;

typedef ScheduleSummarySelector =
    BlocSelector<ScheduleBloc, ScheduleState, ScheduleSummaryEntity?>;
