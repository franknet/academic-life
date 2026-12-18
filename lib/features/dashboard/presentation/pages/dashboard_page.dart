import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/dashboard/presentation/bloc/dashboard/dashboard_bloc.dart';
import 'package:academic_life/features/dashboard/presentation/bloc/dashboard/dashboard_event.dart';
import 'package:academic_life/features/dashboard/presentation/bloc/dashboard/dashboard_state.dart';
import 'package:academic_life/features/dashboard/presentation/components/dashboard_first_use_tip.dart';
import 'package:academic_life/features/dashboard/presentation/components/dashboard_grade_evolution_card.dart';
import 'package:academic_life/features/dashboard/presentation/components/dashboard_header.dart';
import 'package:academic_life/features/dashboard/presentation/components/dashboard_next_payment_card.dart';
import 'package:academic_life/features/dashboard/presentation/components/dashboard_performance_section.dart';
import 'package:academic_life/features/dashboard/presentation/components/dashboard_upcoming_events_section.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/main_navigation.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class DashboardPage extends StatefulWidget {
  final VoidCallback? onNavigateToDisciplines;
  final VoidCallback? onNavigateToSchedule;
  final VoidCallback? onNavigateToFinance;

  const DashboardPage({
    super.key,
    this.onNavigateToDisciplines,
    this.onNavigateToSchedule,
    this.onNavigateToFinance,
  });

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  void initState() {
    super.initState();
    context.read<DashboardBloc>().add(const DashboardInitializedEvent());
  }

  void _openDisciplines(BuildContext context) {
    if (widget.onNavigateToDisciplines != null) {
      widget.onNavigateToDisciplines!();
      return;
    }
    context.push(MainNavigation.disciplines);
  }

  void _openSchedule(BuildContext context) {
    if (widget.onNavigateToSchedule != null) {
      widget.onNavigateToSchedule!();
      return;
    }
    context.push(MainNavigation.schedule);
  }

  void _openFinance(BuildContext context) {
    if (widget.onNavigateToFinance != null) {
      widget.onNavigateToFinance!();
      return;
    }
    context.push(MainNavigation.finance);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final isTablet = MediaQuery.sizeOf(context).width >= 900;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: isTablet ? null : _buildMobileAppBar(context, l10n),
      body: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          if (state.status == DashboardPageStatus.initial ||
              (state.status == DashboardPageStatus.loading &&
                  state.summary == null)) {
            return const CircularProgressIndicator().centered();
          }

          if (state.status == DashboardPageStatus.error &&
              state.summary == null) {
            final errorText =
                (state.errorMessage != null && state.errorMessage!.isNotEmpty)
                ? state.errorMessage!
                : (state.error?.localize(l10n) ??
                      l10n.dashboardErrorLoadFailed);

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  errorText,
                  textAlign: TextAlign.center,
                  style: AppTextStyle.normal14,
                ),
                const SizedBox(height: 12.0),
                FilledButton(
                  onPressed: () => context.read<DashboardBloc>().add(
                    const DashboardInitializedEvent(),
                  ),
                  child: Text(l10n.dashboardRetryAction),
                ),
              ],
            ).withPadding(const EdgeInsets.all(24.0)).centered();
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<DashboardBloc>().add(
                const DashboardInitializedEvent(),
              );
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.all(isTablet ? 24.0 : 16.0),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1320.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DashboardHeader(
                      displayName: state.displayName,
                      summary: state.summary,
                      isEmpty: state.isEmpty,
                      isTablet: isTablet,
                    ),
                    SizedBox(height: isTablet ? 20.0 : 16.0),
                    DashboardPerformanceSection(
                      summary: state.summary,
                      isEmpty: state.isEmpty,
                      isTablet: isTablet,
                      onViewDisciplines: () => _openDisciplines(context),
                      onImportPortal: () => _openDisciplines(context),
                    ),
                    SizedBox(height: isTablet ? 20.0 : 16.0),
                    DashboardGradeEvolutionCard(
                      summary: state.summary,
                      onViewAnalysis: () => _openDisciplines(context),
                    ),
                    SizedBox(height: isTablet ? 20.0 : 16.0),
                    if (isTablet)
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            DashboardUpcomingEventsSection(
                              summary: state.summary,
                              onViewSchedule: () => _openSchedule(context),
                            ).expanded(flex: 6),
                            const SizedBox(width: 16.0),
                            DashboardNextPaymentCard(
                              nextPayment: state.summary?.nextPayment,
                              onViewFinance: () => _openFinance(context),
                            ).expanded(flex: 5),
                          ],
                        ),
                      )
                    else ...[
                      DashboardUpcomingEventsSection(
                        summary: state.summary,
                        onViewSchedule: () => _openSchedule(context),
                      ),
                      const SizedBox(height: 16.0),
                      DashboardNextPaymentCard(
                        nextPayment: state.summary?.nextPayment,
                        onViewFinance: () => _openFinance(context),
                      ),
                    ],
                    if (state.isEmpty) ...[
                      SizedBox(height: isTablet ? 20.0 : 16.0),
                      const DashboardFirstUseTip(),
                    ],
                    const SizedBox(height: 24.0),
                  ],
                ),
              ).centered(),
            ).safeArea(),
          );
        },
      ),
    );
  }

  PreferredSizeWidget _buildMobileAppBar(
    BuildContext context,
    AppLocalizations l10n,
  ) {
    final colorScheme = Theme.of(context).colorScheme;

    return AppBar(
      backgroundColor: colorScheme.surfaceContainerLowest,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      title: Row(
        children: [
          Container(
            width: 34.0,
            height: 34.0,
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Icon(Icons.school, size: 18.0, color: colorScheme.primary),
          ),
          const SizedBox(width: 10.0),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.appTitle,
                style: AppTextStyle.bold12.copyWith(
                  fontSize: 11.0,
                  color: colorScheme.primary,
                ),
              ),
              Text(
                l10n.dashboardTitle,
                style: AppTextStyle.bold18.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
