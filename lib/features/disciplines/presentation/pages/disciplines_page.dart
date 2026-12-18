import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/disciplines/disciplines_bloc.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/disciplines/disciplines_event.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/disciplines/disciplines_state.dart';
import 'package:academic_life/features/disciplines/presentation/components/discipline_empty_state.dart';
import 'package:academic_life/features/disciplines/presentation/components/discipline_filter_chips.dart';
import 'package:academic_life/features/disciplines/presentation/components/discipline_item.dart';
import 'package:academic_life/features/disciplines/presentation/components/discipline_performance_card.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/main_navigation.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class DisciplinesPage extends StatefulWidget {
  const DisciplinesPage({super.key});

  @override
  State<DisciplinesPage> createState() => _DisciplinesPageState();
}

class _DisciplinesPageState extends State<DisciplinesPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<DisciplinesBloc>().add(const DisciplinesFetchEvent());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    context.read<DisciplinesBloc>().add(DisciplinesSearchChangedEvent(query));
  }

  void _onFilterSelected(String filter) {
    context.read<DisciplinesBloc>().add(DisciplinesFilterChangedEvent(filter));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isTablet = screenWidth >= 600;

    return BlocBuilder<DisciplinesBloc, DisciplinesState>(
      builder: (context, state) {
        final semesterLabel =
            (state.summary?.currentSemesterLabel != null &&
                state.summary!.currentSemesterLabel!.isNotEmpty)
            ? state.summary!.currentSemesterLabel!
            : l10n.disciplinesCurrentSemester;

        return Scaffold(
          appBar: AppBar(
            centerTitle: false,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.disciplinesTitle, style: AppTextStyle.bold20),
                Text(
                  l10n.disciplinesSubtitle,
                  style: AppTextStyle.normal12.copyWith(
                    color: theme.colorScheme.outline,
                  ),
                ),
              ],
            ),
            actions: [
              if (isTablet)
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 10.0),
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(8.0),
                    border: Border.all(
                      color: theme.colorScheme.outlineVariant.withValues(
                        alpha: 0.5,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.calendar_today_outlined,
                        size: 16.0,
                        color: theme.colorScheme.outline,
                      ),
                      const SizedBox(width: 6.0),
                      Text(
                        semesterLabel,
                        style: AppTextStyle.bold12.copyWith(
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              if (isTablet) ...[
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: theme.colorScheme.onSurface,
                    side: BorderSide(color: theme.colorScheme.outlineVariant),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14.0,
                      vertical: 8.0,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  icon: const Icon(Icons.upload, size: 18.0),
                  label: Text(l10n.importAction, style: AppTextStyle.bold12),
                  onPressed: () {
                    // TODO: Wire ImportDisciplinesUseCase action.
                  },
                ).withPadding(const EdgeInsets.only(left: 8.0, right: 8.0)),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14.0,
                      vertical: 8.0,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  icon: const Icon(Icons.add, size: 18.0),
                  label: Text(l10n.newAction, style: AppTextStyle.bold12),
                  onPressed: () =>
                      context.push(MainNavigation.disciplinesDiscipline),
                ).withPadding(const EdgeInsets.only(right: 16.0)),
              ] else ...[
                IconButton(
                  style: IconButton.styleFrom(
                    backgroundColor: theme.colorScheme.surface,
                    foregroundColor: theme.colorScheme.primary,
                    side: BorderSide(
                      color: theme.colorScheme.primary.withValues(alpha: 0.3),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  icon: const Icon(Icons.upload, size: 20.0),
                  tooltip: l10n.importAction,
                  onPressed: () {
                    // TODO: Wire ImportDisciplinesUseCase action.
                  },
                ).withPadding(const EdgeInsets.only(right: 6.0)),
                IconButton(
                  style: IconButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: theme.colorScheme.onPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  icon: const Icon(Icons.add, size: 20.0),
                  tooltip: l10n.newAction,
                  onPressed: () =>
                      context.push(MainNavigation.disciplinesDiscipline),
                ).withPadding(const EdgeInsets.only(right: 12.0)),
              ],
            ],
          ),
          body: _buildBody(context, state, isTablet: isTablet),
        );
      },
    );
  }

  Widget _buildBody(
    BuildContext context,
    DisciplinesState state, {
    required bool isTablet,
  }) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    if (state.status == DisciplinesPageStatus.initial ||
        (state.status == DisciplinesPageStatus.loading &&
            state.disciplines.isEmpty)) {
      return const CircularProgressIndicator().centered();
    }

    if (state.status == DisciplinesPageStatus.error &&
        state.disciplines.isEmpty) {
      final errorText =
          (state.errorMessage != null && state.errorMessage!.isNotEmpty)
          ? state.errorMessage!
          : (state.error?.localize(l10n) ?? l10n.disciplinesErrorLoadFailed);

      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              errorText,
              style: AppTextStyle.normal14,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12.0),
            FilledButton(
              onPressed: () => context.read<DisciplinesBloc>().add(
                const DisciplinesFetchEvent(forceRefresh: true),
              ),
              child: Text(l10n.disciplinesRetryAction),
            ),
          ],
        ).withPadding(const EdgeInsets.all(24.0)),
      );
    }

    final hasNoDisciplines = state.disciplines.isEmpty;

    return RefreshIndicator(
      onRefresh: () async {
        context.read<DisciplinesBloc>().add(
          const DisciplinesFetchEvent(forceRefresh: true),
        );
      },
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: DisciplinePerformanceCard(
              summary: state.summary,
              isEmpty: hasNoDisciplines,
            ).withPadding(const EdgeInsets.fromLTRB(16.0, 12.0, 16.0, 12.0)),
          ),
          SliverToBoxAdapter(
            child: Column(
              children: [
                _buildSearchBar(context),
                const SizedBox(height: 12.0),
                DisciplineFilterChips(
                  activeFilter: state.activeFilter,
                  serverFilters: state.summary?.filters ?? const [],
                  onFilterSelected: _onFilterSelected,
                ),
              ],
            ).withPadding(const EdgeInsets.symmetric(horizontal: 16.0)),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 16.0)),
          if (hasNoDisciplines)
            SliverToBoxAdapter(
              child: DisciplineEmptyState(
                onAddDiscipline: () =>
                    context.push(MainNavigation.disciplinesDiscipline),
                onImportPortal: () {},
              ).withPadding(const EdgeInsets.all(16.0)),
            )
          else if (state.filteredDisciplines.isEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 40.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.search_off,
                      size: 48.0,
                      color: theme.colorScheme.outline,
                    ),
                    const SizedBox(height: 12.0),
                    Text(
                      l10n.disciplinesSearchEmptyTitle,
                      style: AppTextStyle.bold16.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4.0),
                    Text(
                      l10n.disciplinesSearchEmptySubtitle,
                      style: AppTextStyle.normal14.copyWith(
                        color: theme.colorScheme.outline,
                      ),
                    ),
                  ],
                ).centered(),
              ),
            )
          else
            _buildResponsiveCourseGrid(
              context,
              state.filteredDisciplines,
              isTablet: isTablet,
            ),
          const SliverToBoxAdapter(child: SizedBox(height: 32.0)),
        ],
      ).safeArea(),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(14.0),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      child: TextField(
        controller: _searchController,
        onChanged: _onSearchChanged,
        style: AppTextStyle.normal14,
        decoration: InputDecoration(
          hintText: l10n.disciplinesSearchHint,
          hintStyle: AppTextStyle.normal14.copyWith(
            color: theme.colorScheme.outline,
          ),
          prefixIcon: Icon(Icons.search, color: theme.colorScheme.outline),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 12.0),
        ),
      ),
    );
  }

  Widget _buildResponsiveCourseGrid(
    BuildContext context,
    List<DisciplineEntity> disciplines, {
    required bool isTablet,
  }) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: isTablet ? 2 : 1,
          crossAxisSpacing: 16.0,
          mainAxisSpacing: 14.0,
          mainAxisExtent: 220.0,
        ),
        delegate: SliverChildBuilderDelegate((context, index) {
          final discipline = disciplines[index];
          return DisciplineItem(
            discipline: discipline,
            onTap: () {
              context.push(
                MainNavigation.disciplinesDiscipline,
                extra: discipline,
              );
            },
          );
        }, childCount: disciplines.length),
      ),
    );
  }
}
