import 'package:academic_life/features/disciplines_add/presentation/bloc/grades/grades_event.dart';
import 'package:academic_life/features/disciplines_add/presentation/bloc/grades/grades_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GradesBloc extends Bloc<GradesEvent, GradesState> {
  GradesBloc() : super(GradesInitialState());
}
