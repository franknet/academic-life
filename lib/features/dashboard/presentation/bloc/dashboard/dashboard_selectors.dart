import 'package:academic_life/features/dashboard/domain/entities/dashboard_summary_entity.dart';
import 'package:academic_life/features/dashboard/presentation/bloc/dashboard/dashboard_bloc.dart';
import 'package:academic_life/features/dashboard/presentation/bloc/dashboard/dashboard_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

typedef DashboardStatusSelector =
    BlocSelector<DashboardBloc, DashboardState, DashboardPageStatus>;

typedef DashboardSummarySelector =
    BlocSelector<DashboardBloc, DashboardState, DashboardSummaryEntity?>;
