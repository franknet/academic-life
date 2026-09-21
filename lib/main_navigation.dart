import 'package:academic_life/features/disciplines/presentation/pages/disciplines_page.dart';
import 'package:academic_life/features/disciplines_add/presentation/bloc/disciplines/disciplines_bloc.dart';
import 'package:academic_life/features/disciplines_add/presentation/bloc/grades/grades_bloc.dart';
import 'package:academic_life/features/disciplines_add/presentation/pages/disciplines_add_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class MainNavigation {
  static const String disciplines = '/disciplines';
  static const String disciplinesAdd = '/disciplines/add';
  static const String home = '/';
}

GoRouter get mainRouter => GoRouter(
  initialLocation: MainNavigation.disciplinesAdd,
  routes: [
    GoRoute(
      path: MainNavigation.home,
      builder: (context, state) => const Placeholder(),
    ),
    GoRoute(
      path: MainNavigation.disciplines,
      builder: (context, state) => const DisciplinesPage(),
    ),
    GoRoute(
      path: MainNavigation.disciplinesAdd,
      builder: (context, state) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => DisciplinesBloc()),
          BlocProvider(create: (context) => GradesBloc()),
        ],
        child: const DisciplinesAddPage(),
      ),
    ),
  ],
);
