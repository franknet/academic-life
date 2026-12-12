import 'package:academic_life/features/home/domain/entities/home_tab.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class HomeNavDestination {
  final HomeTab tab;
  final IconData icon;
  final IconData selectedIcon;
  final String label;

  const HomeNavDestination({
    required this.tab,
    required this.icon,
    required this.selectedIcon,
    required this.label,
  });

  static List<HomeNavDestination> buildList(AppLocalizations l10n) => [
    HomeNavDestination(
      tab: HomeTab.dashboard,
      icon: Icons.dashboard_outlined,
      selectedIcon: Icons.dashboard,
      label: l10n.homeNavDashboard,
    ),
    HomeNavDestination(
      tab: HomeTab.disciplines,
      icon: Icons.menu_book_outlined,
      selectedIcon: Icons.menu_book,
      label: l10n.homeNavDisciplines,
    ),
    HomeNavDestination(
      tab: HomeTab.schedule,
      icon: Icons.calendar_month_outlined,
      selectedIcon: Icons.calendar_month,
      label: l10n.homeNavSchedule,
    ),
    HomeNavDestination(
      tab: HomeTab.finance,
      icon: Icons.account_balance_wallet_outlined,
      selectedIcon: Icons.account_balance_wallet,
      label: l10n.homeNavFinance,
    ),
    HomeNavDestination(
      tab: HomeTab.profile,
      icon: Icons.person_outline,
      selectedIcon: Icons.person,
      label: l10n.homeNavProfile,
    ),
  ];
}
