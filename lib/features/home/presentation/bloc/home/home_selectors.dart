import 'package:academic_life/features/home/domain/entities/home_tab.dart';
import 'package:academic_life/features/home/presentation/bloc/home/home_bloc.dart';
import 'package:academic_life/features/home/presentation/bloc/home/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

typedef HomeTabSelector = BlocSelector<HomeBloc, HomeState, HomeTab>;
