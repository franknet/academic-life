import 'package:academic_life/di/dependecies_manager.dart';
import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_bloc.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/disciplines/disciplines_bloc.dart';
import 'package:academic_life/features/disciplines/presentation/pages/discipline_page.dart';
import 'package:academic_life/features/disciplines/presentation/pages/disciplines_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class MainNavigation {
  static const String disciplines = '/disciplines';
  static const String disciplinesDiscipline = '/disciplines/discipline';
  static const String home = '/';
}

GoRouter get mainRouter {
  final di = DependenciesManager.instance;
  return GoRouter(
    initialLocation: MainNavigation.disciplines,
    routes: [
      GoRoute(
        path: MainNavigation.home,
        builder: (context, state) => BlocProvider(
          create: (context) => di.get<DisciplinesBloc>(),
          child: const DisciplinesPage(),
        ),
      ),
      GoRoute(
        path: MainNavigation.disciplines,
        builder: (context, state) => BlocProvider(
          create: (context) => di.get<DisciplinesBloc>(),
          child: const DisciplinesPage(),
        ),
      ),
      GoRoute(
        path: MainNavigation.disciplinesDiscipline,
        builder: (context, state) {
          final discipline = state.extra as DisciplineEntity?;
          return BlocProvider(
            create: (context) =>
                di.getWithParam<DisciplineBloc, DisciplineEntity?>(discipline),
            child: DisciplinePage(initialDiscipline: discipline),
          );
        },
      ),
    ],
  );
}
