import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/di/dependecies_manager.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/disciplines/disciplines_bloc.dart';
import 'package:academic_life/features/disciplines/presentation/pages/disciplines_page.dart';
import 'package:academic_life/features/finance/presentation/bloc/finance/finance_bloc.dart';
import 'package:academic_life/features/finance/presentation/pages/finance_page.dart';
import 'package:academic_life/features/home/domain/entities/home_tab.dart';
import 'package:academic_life/features/home/presentation/bloc/home/home_bloc.dart';
import 'package:academic_life/features/home/presentation/bloc/home/home_event.dart';
import 'package:academic_life/features/home/presentation/bloc/home/home_selectors.dart';
import 'package:academic_life/features/home/presentation/components/home_bottom_nav_bar.dart';
import 'package:academic_life/features/home/presentation/components/home_nav_destination.dart';
import 'package:academic_life/features/home/presentation/components/home_navigation_rail.dart';
import 'package:academic_life/features/home/presentation/components/home_placeholder_view.dart';
import 'package:academic_life/features/home/presentation/components/home_sidebar.dart';
import 'package:academic_life/features/profile/presentation/bloc/profile/profile_bloc.dart';
import 'package:academic_life/features/profile/presentation/pages/profile_page.dart';
import 'package:academic_life/features/schedule/presentation/bloc/schedule/schedule_bloc.dart';
import 'package:academic_life/features/schedule/presentation/pages/schedule_page.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(const HomeInitializedEvent());
    _pages = [
      const _HomeTabPlaceholder(tab: HomeTab.dashboard),
      BlocProvider(
        create: (_) => DependenciesManager.instance.get<DisciplinesBloc>(),
        child: const DisciplinesPage(),
      ),
      BlocProvider(
        create: (_) => DependenciesManager.instance.get<ScheduleBloc>(),
        child: const SchedulePage(),
      ),
      BlocProvider(
        create: (_) => DependenciesManager.instance.get<FinanceBloc>(),
        child: const FinancePage(),
      ),
      BlocProvider(
        create: (_) => DependenciesManager.instance.get<ProfileBloc>(),
        child: const ProfilePage(),
      ),
    ];
  }

  void _onTabSelected(HomeTab tab) {
    context.read<HomeBloc>().add(HomeTabSelectedEvent(tab: tab));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final destinations = HomeNavDestination.buildList(l10n);
    final orientation = MediaQuery.orientationOf(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final useSidebar = width >= 900;
        final useRail =
            !useSidebar &&
            (width >= 600 || orientation == Orientation.landscape);

        return HomeTabSelector(
          selector: (state) => state.selectedTab,
          builder: (context, selectedTab) {
            final content = IndexedStack(
              index: selectedTab.index,
              children: _pages,
            );

            if (useSidebar) {
              return Scaffold(
                body: Row(
                  children: [
                    HomeSidebar(
                      destinations: destinations,
                      selectedTab: selectedTab,
                      onTabSelected: _onTabSelected,
                    ),
                    content.expanded(),
                  ],
                ),
              );
            }

            if (useRail) {
              return Scaffold(
                body: Row(
                  children: [
                    HomeNavigationRail(
                      destinations: destinations,
                      selectedTab: selectedTab,
                      onTabSelected: _onTabSelected,
                    ),
                    content.expanded(),
                  ],
                ),
              );
            }

            return Scaffold(
              body: content,
              bottomNavigationBar: HomeBottomNavBar(
                destinations: destinations,
                selectedTab: selectedTab,
                onTabSelected: _onTabSelected,
              ),
            );
          },
        );
      },
    );
  }
}

class _HomeTabPlaceholder extends StatelessWidget {
  final HomeTab tab;

  const _HomeTabPlaceholder({required this.tab});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return switch (tab) {
      HomeTab.dashboard => HomePlaceholderView(
        icon: Icons.dashboard_outlined,
        title: l10n.homeNavDashboard,
      ),
      HomeTab.disciplines => HomePlaceholderView(
        icon: Icons.menu_book_outlined,
        title: l10n.homeNavDisciplines,
      ),
      HomeTab.schedule => HomePlaceholderView(
        icon: Icons.calendar_month_outlined,
        title: l10n.homeNavSchedule,
      ),
      HomeTab.finance => HomePlaceholderView(
        icon: Icons.account_balance_wallet_outlined,
        title: l10n.homeNavFinance,
      ),
      HomeTab.profile => HomePlaceholderView(
        icon: Icons.person_2_rounded,
        title: l10n.homeNavProfile,
      ),
    };
  }
}
