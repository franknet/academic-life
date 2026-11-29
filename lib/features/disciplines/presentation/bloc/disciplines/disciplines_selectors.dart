import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/disciplines/disciplines_bloc.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/disciplines/disciplines_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

typedef DisciplinesListSelector =
    BlocSelector<DisciplinesBloc, DisciplinesState, List<DisciplineEntity>>;
typedef DisciplinesFilterSelector =
    BlocSelector<DisciplinesBloc, DisciplinesState, String>;
typedef DisciplinesStatsSelector =
    BlocSelector<DisciplinesBloc, DisciplinesState, (double, int, int, int)>;
