import 'package:academic_life/features/disciplines/domain/entities/grade_entity.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_bloc.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

typedef DisciplineBlocTextSelector =
    BlocSelector<DisciplineBloc, DisciplinePageState, String>;
typedef DisciplineBlocGradesSelector =
    BlocSelector<DisciplineBloc, DisciplinePageState, List<GradeEntity>>;
typedef DisciplineBlocColorSelector =
    BlocSelector<DisciplineBloc, DisciplinePageState, String>;
typedef DisciplineBlocSystemSelector =
    BlocSelector<DisciplineBloc, DisciplinePageState, String>;
typedef DisciplineBlocTimesSelector =
    BlocSelector<DisciplineBloc, DisciplinePageState, List<String>>;
typedef DisciplineBlocStatusSelector =
    BlocSelector<DisciplineBloc, DisciplinePageState, DisciplinePageStatus>;
