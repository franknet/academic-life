import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/domain/entities/disciplines_summary_entity.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/disciplines/disciplines_bloc.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/disciplines/disciplines_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

typedef DisciplinesStatusSelector =
    BlocSelector<DisciplinesBloc, DisciplinesState, DisciplinesPageStatus>;
typedef DisciplinesListSelector =
    BlocSelector<DisciplinesBloc, DisciplinesState, List<DisciplineEntity>>;
typedef DisciplinesFilterSelector =
    BlocSelector<DisciplinesBloc, DisciplinesState, String>;
typedef DisciplinesSummarySelector =
    BlocSelector<DisciplinesBloc, DisciplinesState, DisciplinesSummaryEntity?>;
