import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/di/dependecies_manager.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';
import 'package:academic_life/features/schedule/presentation/bloc/event_form/schedule_event_form_bloc.dart';
import 'package:academic_life/features/schedule/presentation/bloc/event_form/schedule_event_form_params.dart';
import 'package:academic_life/features/schedule/presentation/bloc/schedule/schedule_bloc.dart';
import 'package:academic_life/features/schedule/presentation/bloc/schedule/schedule_event.dart';
import 'package:academic_life/features/schedule/presentation/bloc/schedule/schedule_state.dart';
import 'package:academic_life/features/schedule/presentation/components/schedule_date_formatter.dart';
import 'package:academic_life/features/schedule/presentation/components/schedule_day_view.dart';
import 'package:academic_life/features/schedule/presentation/components/schedule_empty_state.dart';
import 'package:academic_life/features/schedule/presentation/components/schedule_event_card.dart';
import 'package:academic_life/features/schedule/presentation/components/schedule_month_calendar.dart';
import 'package:academic_life/features/schedule/presentation/components/schedule_period_bar.dart';
import 'package:academic_life/features/schedule/presentation/components/schedule_view_switcher.dart';
import 'package:academic_life/features/schedule/presentation/components/schedule_week_calendar.dart';
import 'package:academic_life/features/schedule/presentation/pages/schedule_event_form_page.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/main_navigation.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key});

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  @override
  void initState() {
    super.initState();
    context.read<ScheduleBloc>().add(const ScheduleInitializedEvent());
  }

  void _openEventForm(
    BuildContext context, {
    required bool isTablet,
    ScheduleEventEntity? event,
    DateTime? initialDate,
  }) {
    final params = ScheduleEventFormParams(
      initialEvent: event,
      initialDate: initialDate,
    );

    if (isTablet) {
      showDialog<void>(
        context: context,
        builder: (_) => BlocProvider(
          create: (_) => DependenciesManager.instance
              .getWithParam<ScheduleEventFormBloc, ScheduleEventFormParams?>(
                params,
              ),
          child: const ScheduleEventFormPage(isTablet: true),
        ),
      );
      return;
    }

    context.push(MainNavigation.scheduleEvent, extra: params);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final isTablet = MediaQuery.sizeOf(context).width >= 900;

    return BlocBuilder<ScheduleBloc, ScheduleState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: colorScheme.surface,
          appBar: isTablet
              ? _buildTabletAppBar(context, l10n, state)
              : _buildMobileAppBar(context, l10n, state),
          body: _buildBody(context, l10n, state, isTablet: isTablet),
        );
      },
    );
  }

  PreferredSizeWidget _buildMobileAppBar(
    BuildContext context,
    AppLocalizations l10n,
    ScheduleState state,
  ) {
    final colorScheme = Theme.of(context).colorScheme;

    return AppBar(
      backgroundColor: colorScheme.surfaceContainerLowest,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.scheduleTitle, style: AppTextStyle.bold20),
          Text(
            l10n.scheduleSubtitle,
            style: AppTextStyle.normal12.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          style: IconButton.styleFrom(
            backgroundColor: colorScheme.surfaceContainerLowest,
            foregroundColor: colorScheme.primary,
            side: BorderSide(
              color: colorScheme.primary.withValues(alpha: 0.35),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
          ),
          icon: const Icon(Icons.upload, size: 20.0),
          tooltip: l10n.scheduleImportAction,
          onPressed: () {},
        ).withPadding(const EdgeInsets.only(right: 6.0)),
        IconButton(
          style: IconButton.styleFrom(
            backgroundColor: colorScheme.primary,
            foregroundColor: colorScheme.onPrimary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
          ),
          icon: const Icon(Icons.add, size: 20.0),
          tooltip: l10n.scheduleNewEventAction,
          onPressed: () => _openEventForm(
            context,
            isTablet: false,
            initialDate: state.selectedDate,
          ),
        ).withPadding(const EdgeInsets.only(right: 12.0)),
      ],
    );
  }

  PreferredSizeWidget _buildTabletAppBar(
    BuildContext context,
    AppLocalizations l10n,
    ScheduleState state,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final semesterLabel =
        (state.summary?.currentSemesterLabel != null &&
            state.summary!.currentSemesterLabel!.isNotEmpty)
        ? state.summary!.currentSemesterLabel!
        : l10n.disciplinesCurrentSemester;
    final semesterCaption =
        (state.summary?.currentSemesterCaption != null &&
            state.summary!.currentSemesterCaption!.isNotEmpty)
        ? state.summary!.currentSemesterCaption!
        : l10n.scheduleSemesterCaption;

    return AppBar(
      backgroundColor: colorScheme.surfaceContainerLowest,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      toolbarHeight: 72.0,
      centerTitle: false,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.scheduleTitle, style: AppTextStyle.bold24),
          Text(
            l10n.scheduleTabletSubtitle,
            style: AppTextStyle.normal12.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
      actions: [
        Container(
          margin: const EdgeInsets.symmetric(vertical: 12.0),
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(10.0),
            border: Border.all(
              color: colorScheme.outlineVariant.withValues(alpha: 0.6),
            ),
          ),
          child: Row(
            children: [
              Icon(Icons.school, size: 18.0, color: colorScheme.primary),
              const SizedBox(width: 8.0),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    semesterCaption,
                    style: AppTextStyle.bold12.copyWith(
                      fontSize: 9.5,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    semesterLabel,
                    style: AppTextStyle.bold12.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 10.0),
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
            foregroundColor: colorScheme.onSurface,
            side: BorderSide(color: colorScheme.outlineVariant),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
          ),
          onPressed: () {},
          icon: const Icon(Icons.upload, size: 18.0),
          label: Text(l10n.scheduleImportAction, style: AppTextStyle.bold12),
        ),
        const SizedBox(width: 8.0),
        FilledButton.icon(
          style: FilledButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
          ),
          onPressed: () => _openEventForm(
            context,
            isTablet: true,
            initialDate: state.selectedDate,
          ),
          icon: const Icon(Icons.add, size: 18.0),
          label: Text(l10n.scheduleNewEventAction, style: AppTextStyle.bold12),
        ).withPadding(const EdgeInsets.only(right: 16.0)),
      ],
    );
  }

  Widget _buildBody(
    BuildContext context,
    AppLocalizations l10n,
    ScheduleState state, {
    required bool isTablet,
  }) {
    if (state.status == SchedulePageStatus.initial ||
        (state.status == SchedulePageStatus.loading && state.events.isEmpty)) {
      return const CircularProgressIndicator().centered();
    }

    if (state.status == SchedulePageStatus.error && state.events.isEmpty) {
      final errorText =
          (state.errorMessage != null && state.errorMessage!.isNotEmpty)
          ? state.errorMessage!
          : (state.error?.localize(l10n) ?? l10n.scheduleErrorLoadFailed);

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
            onPressed: () => context.read<ScheduleBloc>().add(
              const ScheduleInitializedEvent(),
            ),
            child: Text(l10n.scheduleRetryAction),
          ),
        ],
      ).withPadding(const EdgeInsets.all(24.0)).centered();
    }

    if (isTablet) {
      return _buildTabletBody(context, l10n, state);
    }
    return _buildMobileBody(context, l10n, state);
  }

  Widget _buildMobileBody(
    BuildContext context,
    AppLocalizations l10n,
    ScheduleState state,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final bloc = context.read<ScheduleBloc>();

    final List<ScheduleEventEntity> listedEvents;
    final String sectionHeading;
    if (state.viewMode == ScheduleViewMode.week) {
      listedEvents = state.eventsForWeek(state.selectedDate);
      sectionHeading = l10n.scheduleWeekHeading(
        ScheduleDateFormatter.formatWeekRange(l10n, state.selectedDate),
      );
    } else if (state.viewMode == ScheduleViewMode.day) {
      listedEvents = state.eventsForDate(state.selectedDate);
      sectionHeading = l10n.scheduleDayScheduleHeading(
        ScheduleDateFormatter.formatShortDayMonth(l10n, state.selectedDate),
      );
    } else {
      listedEvents = state.eventsForDate(state.selectedDate);
      sectionHeading = l10n.scheduleEventsOfDay(
        ScheduleDateFormatter.formatDayWithMonth(l10n, state.selectedDate),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ScheduleViewSwitcher(
            selectedMode: state.viewMode,
            onModeChanged: (mode) => bloc.add(ScheduleViewModeChangedEvent(mode)),
          ),
          const SizedBox(height: 14.0),
          Container(
            padding: const EdgeInsets.all(14.0),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(16.0),
              border: Border.all(
                color: colorScheme.outlineVariant.withValues(alpha: 0.6),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SchedulePeriodBar(
                  viewMode: state.viewMode,
                  selectedDate: state.selectedDate,
                  focusedMonth: state.focusedMonth,
                  onNavigate: (dir) =>
                      bloc.add(SchedulePeriodNavigatedEvent(dir)),
                  onViewModeChanged: (mode) =>
                      bloc.add(ScheduleViewModeChangedEvent(mode)),
                  isTablet: false,
                ),
                const SizedBox(height: 14.0),
                if (state.viewMode == ScheduleViewMode.month)
                  ScheduleMonthCalendar(
                    focusedMonth: state.focusedMonth,
                    selectedDate: state.selectedDate,
                    eventsForDate: state.eventsForDate,
                    onDateSelected: (d) => bloc.add(ScheduleDateSelectedEvent(d)),
                    isTablet: false,
                  )
                else if (state.viewMode == ScheduleViewMode.week)
                  ScheduleWeekCalendar(
                    selectedDate: state.selectedDate,
                    eventsForDate: state.eventsForDate,
                    onDateSelected: (d) => bloc.add(ScheduleDateSelectedEvent(d)),
                    isTablet: false,
                  )
                else
                  ScheduleDayView(
                    selectedDate: state.selectedDate,
                    dayEvents: listedEvents,
                    isTablet: false,
                  ),
              ],
            ),
          ),
          const SizedBox(height: 18.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  sectionHeading,
                  style: AppTextStyle.bold16.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 4.0,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainer,
                  borderRadius: BorderRadius.circular(9999.0),
                ),
                child: Text(
                  l10n.scheduleEventCount(listedEvents.length),
                  style: AppTextStyle.bold12.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12.0),
          if (state.events.isEmpty)
            ScheduleEmptyState(
              onAddEvent: () => _openEventForm(
                context,
                isTablet: false,
                initialDate: state.selectedDate,
              ),
              onImport: () {},
            )
          else if (listedEvents.isEmpty)
            ScheduleDayEmptyCard(
              title: l10n.scheduleDayEmptyTitle,
              subtitle: l10n.scheduleDayEmptySubtitle,
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: listedEvents.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10.0),
              itemBuilder: (context, index) {
                final item = listedEvents[index];
                return ScheduleEventCard(
                  event: item,
                  showDateAsSecondaryTime: state.viewMode == ScheduleViewMode.week,
                  onTap: () =>
                      _openEventForm(context, isTablet: false, event: item),
                );
              },
            ),
          const SizedBox(height: 24.0),
        ],
      ).safeArea(),
    );
  }

  Widget _buildTabletBody(
    BuildContext context,
    AppLocalizations l10n,
    ScheduleState state,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final bloc = context.read<ScheduleBloc>();
    final selectedDayEvents = state.eventsForDate(state.selectedDate);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1320.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Main Calendar Panel
            Container(
              padding: const EdgeInsets.all(18.0),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(16.0),
                border: Border.all(
                  color: colorScheme.outlineVariant.withValues(alpha: 0.6),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SchedulePeriodBar(
                    viewMode: state.viewMode,
                    selectedDate: state.selectedDate,
                    focusedMonth: state.focusedMonth,
                    onNavigate: (dir) =>
                        bloc.add(SchedulePeriodNavigatedEvent(dir)),
                    onViewModeChanged: (mode) =>
                        bloc.add(ScheduleViewModeChangedEvent(mode)),
                    isTablet: true,
                  ),
                  const SizedBox(height: 16.0),
                  if (state.viewMode == ScheduleViewMode.month)
                    ScheduleMonthCalendar(
                      focusedMonth: state.focusedMonth,
                      selectedDate: state.selectedDate,
                      eventsForDate: state.eventsForDate,
                      onDateSelected: (d) =>
                          bloc.add(ScheduleDateSelectedEvent(d)),
                      onEventTap: (ev) =>
                          _openEventForm(context, isTablet: true, event: ev),
                      isTablet: true,
                    )
                  else if (state.viewMode == ScheduleViewMode.week)
                    ScheduleWeekCalendar(
                      selectedDate: state.selectedDate,
                      eventsForDate: state.eventsForDate,
                      onDateSelected: (d) =>
                          bloc.add(ScheduleDateSelectedEvent(d)),
                      onEventTap: (ev) =>
                          _openEventForm(context, isTablet: true, event: ev),
                      isTablet: true,
                    )
                  else
                    ScheduleDayView(
                      selectedDate: state.selectedDate,
                      dayEvents: selectedDayEvents,
                      onEventTap: (ev) =>
                          _openEventForm(context, isTablet: true, event: ev),
                      isTablet: true,
                    ),
                ],
              ),
            ).expanded(flex: 7),
            const SizedBox(width: 20.0),
            // Right Side Day Details Panel
            SizedBox(
              width: 340.0,
              child: Container(
                padding: const EdgeInsets.all(18.0),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(16.0),
                  border: Border.all(
                    color: colorScheme.outlineVariant.withValues(alpha: 0.6),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.scheduleDayDetailsTitle.toUpperCase(),
                      style: AppTextStyle.bold12.copyWith(
                        fontSize: 11.0,
                        color: colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 4.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            ScheduleDateFormatter.formatDayWithMonth(
                              l10n,
                              state.selectedDate,
                              includeYear: true,
                            ),
                            style: AppTextStyle.bold18.copyWith(
                              color: colorScheme.onSurface,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10.0,
                            vertical: 4.0,
                          ),
                          decoration: BoxDecoration(
                            color: colorScheme.surfaceContainer,
                            borderRadius: BorderRadius.circular(9999.0),
                          ),
                          child: Text(
                            l10n.scheduleEventCount(selectedDayEvents.length),
                            style: AppTextStyle.bold12.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14.0),
                    Divider(
                      height: 1.0,
                      color: colorScheme.outlineVariant.withValues(alpha: 0.5),
                    ),
                    const SizedBox(height: 14.0),
                    if (state.events.isEmpty)
                      ScheduleEmptyState(
                        onAddEvent: () => _openEventForm(
                          context,
                          isTablet: true,
                          initialDate: state.selectedDate,
                        ),
                        onImport: () {},
                      )
                    else if (selectedDayEvents.isEmpty)
                      ScheduleDayEmptyCard(
                        title: l10n.scheduleFreeDayTitle,
                        subtitle: l10n.scheduleFreeDaySubtitle,
                      )
                    else
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: selectedDayEvents.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 10.0),
                        itemBuilder: (context, index) {
                          final ev = selectedDayEvents[index];
                          return ScheduleEventCard(
                            event: ev,
                            compact: true,
                            onTap: () => _openEventForm(
                              context,
                              isTablet: true,
                              event: ev,
                            ),
                          );
                        },
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ).centered(),
    );
  }
}
