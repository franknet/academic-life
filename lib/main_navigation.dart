import 'package:academic_life/di/dependecies_manager.dart';
import 'package:academic_life/features/auth/presentation/bloc/login/login_bloc.dart';
import 'package:academic_life/features/auth/presentation/bloc/recover_password/recover_password_bloc.dart';
import 'package:academic_life/features/auth/presentation/bloc/register/register_bloc.dart';
import 'package:academic_life/features/auth/presentation/pages/login_page.dart';
import 'package:academic_life/features/auth/presentation/pages/recover_password_page.dart';
import 'package:academic_life/features/auth/presentation/pages/register_page.dart';
import 'package:academic_life/features/dashboard/presentation/bloc/dashboard/dashboard_bloc.dart';
import 'package:academic_life/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_bloc.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/disciplines/disciplines_bloc.dart';
import 'package:academic_life/features/disciplines/presentation/pages/discipline_page.dart';
import 'package:academic_life/features/disciplines/presentation/pages/disciplines_page.dart';
import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/finance/presentation/bloc/finance/finance_bloc.dart';
import 'package:academic_life/features/finance/presentation/bloc/payment_detail/finance_payment_detail_bloc.dart';
import 'package:academic_life/features/finance/presentation/pages/finance_page.dart';
import 'package:academic_life/features/finance/presentation/pages/finance_payment_detail_page.dart';
import 'package:academic_life/features/home/presentation/bloc/home/home_bloc.dart';
import 'package:academic_life/features/home/presentation/pages/home_page.dart';
import 'package:academic_life/features/profile/presentation/bloc/profile/profile_bloc.dart';
import 'package:academic_life/features/profile/presentation/pages/profile_page.dart';
import 'package:academic_life/features/schedule/presentation/bloc/event_form/schedule_event_form_bloc.dart';
import 'package:academic_life/features/schedule/presentation/bloc/event_form/schedule_event_form_params.dart';
import 'package:academic_life/features/schedule/presentation/bloc/schedule/schedule_bloc.dart';
import 'package:academic_life/features/schedule/presentation/pages/schedule_event_form_page.dart';
import 'package:academic_life/features/schedule/presentation/pages/schedule_page.dart';
import 'package:academic_life/features/subscription/presentation/bloc/subscription/subscription_bloc.dart';
import 'package:academic_life/features/subscription/presentation/pages/subscription_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class MainNavigation {
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String disciplines = '/disciplines';
  static const String disciplinesDiscipline = '/disciplines/discipline';
  static const String subscription = '/subscription';
  static const String profile = '/profile';
  static const String finance = '/finance';
  static const String financePaymentDetail = '/finance/payment';
  static const String schedule = '/schedule';
  static const String scheduleEvent = '/schedule/event';
  static const String dashboard = '/dashboard';
  static const String home = '/';
}

GoRouter get mainRouter {
  final di = DependenciesManager.instance;
  return GoRouter(
    initialLocation: MainNavigation.login,
    routes: [
      GoRoute(
        path: MainNavigation.login,
        builder: (context, state) => BlocProvider(
          create: (context) => di.get<LoginBloc>(),
          child: const LoginPage(),
        ),
      ),
      GoRoute(
        path: MainNavigation.register,
        builder: (context, state) => BlocProvider(
          create: (context) => di.get<RegisterBloc>(),
          child: const RegisterPage(),
        ),
      ),
      GoRoute(
        path: MainNavigation.forgotPassword,
        builder: (context, state) => BlocProvider(
          create: (context) => di.get<RecoverPasswordBloc>(),
          child: const RecoverPasswordPage(),
        ),
      ),
      GoRoute(
        path: MainNavigation.dashboard,
        builder: (context, state) => BlocProvider(
          create: (context) => di.get<DashboardBloc>(),
          child: const DashboardPage(),
        ),
      ),
      GoRoute(
        path: MainNavigation.home,
        builder: (context, state) => BlocProvider(
          create: (context) => di.get<HomeBloc>(),
          child: const HomePage(),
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
      GoRoute(
        path: MainNavigation.subscription,
        builder: (context, state) => BlocProvider(
          create: (context) => di.get<SubscriptionBloc>(),
          child: const SubscriptionPage(),
        ),
      ),
      GoRoute(
        path: MainNavigation.profile,
        builder: (context, state) => BlocProvider(
          create: (context) => di.get<ProfileBloc>(),
          child: const ProfilePage(),
        ),
      ),
      GoRoute(
        path: MainNavigation.finance,
        builder: (context, state) => BlocProvider(
          create: (context) => di.get<FinanceBloc>(),
          child: const FinancePage(),
        ),
      ),
      GoRoute(
        path: MainNavigation.financePaymentDetail,
        builder: (context, state) {
          final payment = state.extra as PaymentEntity;
          return BlocProvider(
            create: (context) =>
                di.getWithParam<FinancePaymentDetailBloc, PaymentEntity>(
                  payment,
                ),
            child: const FinancePaymentDetailPage(isTablet: false),
          );
        },
      ),
      GoRoute(
        path: MainNavigation.schedule,
        builder: (context, state) => BlocProvider(
          create: (context) => di.get<ScheduleBloc>(),
          child: const SchedulePage(),
        ),
      ),
      GoRoute(
        path: MainNavigation.scheduleEvent,
        builder: (context, state) {
          final params = state.extra as ScheduleEventFormParams?;
          return BlocProvider(
            create: (context) =>
                di.getWithParam<ScheduleEventFormBloc, ScheduleEventFormParams?>(
                  params,
                ),
            child: const ScheduleEventFormPage(isTablet: false),
          );
        },
      ),
    ],
  );
}
