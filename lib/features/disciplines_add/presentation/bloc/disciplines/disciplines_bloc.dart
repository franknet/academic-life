import 'package:academic_life/features/disciplines_add/presentation/bloc/disciplines/disciplines_event.dart';
import 'package:academic_life/features/disciplines_add/presentation/bloc/disciplines/disciplines_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DisciplinesBloc extends Bloc<DisciplinesEvent, DisciplinesState> {
  DisciplinesBloc() : super(DisciplinesInitialState());
}
