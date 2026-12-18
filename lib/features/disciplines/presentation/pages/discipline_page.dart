import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/domain/entities/grade_entity.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_bloc.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_event.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_selectors.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_state.dart';
import 'package:academic_life/features/disciplines/presentation/components/discipline_grade_item.dart';
import 'package:academic_life/features/disciplines/presentation/components/new_grade_bottom_sheet.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class DisciplinePage extends StatefulWidget {
  final DisciplineEntity? initialDiscipline;

  const DisciplinePage({super.key, this.initialDiscipline});

  @override
  State<DisciplinePage> createState() => _DisciplinePageState();
}

class _DisciplinePageState extends State<DisciplinePage> {
  late DisciplineBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = context.read<DisciplineBloc>();
    _bloc.add(const DisciplineFetchEvent());
  }

  void _openGradeSheet(
    BuildContext context, {
    GradeEntity? grade,
    int? editIndex,
  }) {
    final screenWidth = MediaQuery.sizeOf(context).width;

    void handleSave(GradeEntity saved) {
      if (editIndex != null) {
        _bloc.add(DisciplineGradeEditEvent(index: editIndex, grade: saved));
      } else {
        _bloc.add(DisciplineAddGradeEvent(grade: saved));
      }
    }

    if (screenWidth >= 700) {
      showDialog(
        context: context,
        builder: (dialogContext) => Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: NewGradeBottomSheet(
              initialGrade: grade,
              onSave: handleSave,
            ),
          ),
        ),
      );
    } else {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
        ),
        builder: (sheetContext) =>
            NewGradeBottomSheet(initialGrade: grade, onSave: handleSave),
      );
    }
  }

  void _showAddScheduleDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.disciplineAddScheduleTitle, style: AppTextStyle.bold16),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: l10n.disciplineAddScheduleHint,
            border: const OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.disciplineCancelAction),
          ),
          FilledButton(
            onPressed: () {
              final value = controller.text.trim();
              if (value.isNotEmpty) {
                _bloc.add(DisciplineAddScheduleTimeEvent(time: value));
              }
              Navigator.of(ctx).pop();
            },
            child: Text(l10n.disciplineAddAction),
          ),
        ],
      ),
    ).whenComplete(controller.dispose);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isCompact = screenWidth < 600;
    final isTabletCockpit = screenWidth >= 900;
    final isEditing = widget.initialDiscipline != null;

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isEditing
                    ? l10n.disciplineEditTitle
                    : l10n.disciplineNewTitle,
                style: AppTextStyle.bold20,
              ),
              Text(
                isEditing
                    ? l10n.disciplineEditSubtitle
                    : l10n.disciplineNewSubtitle,
                style: AppTextStyle.normal12.copyWith(
                  color: theme.colorScheme.outline,
                ),
              ),
            ],
          ),
        ),
        actions: [
          if (screenWidth >= 600)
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
                    l10n.disciplinesCurrentSemester,
                    style: AppTextStyle.bold12.copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          IconButton(icon: const Icon(Icons.help_outline), onPressed: () {}),
          if (!isCompact) ...[
            if (isEditing)
              _buildDeleteButton(
                context,
              ).withPadding(const EdgeInsets.only(right: 8.0)),
            _buildSaveButton(
              context,
              isEditing: isEditing,
            ).withPadding(const EdgeInsets.only(right: 16.0)),
          ],
        ],
      ),
      bottomNavigationBar: isCompact
          ? _buildCompactBottomBar(context, isEditing: isEditing)
          : null,
      body: BlocListener<DisciplineBloc, DisciplinePageState>(
        listenWhen: (previous, current) =>
            previous.status != current.status ||
            previous.error != current.error ||
            previous.errorMessage != current.errorMessage,
        listener: (context, state) {
          if (state.status == DisciplinePageStatus.success) {
            _showResultDialog(
              context,
              title: isEditing
                  ? l10n.disciplineUpdatedDialogTitle
                  : l10n.disciplineSavedDialogTitle,
              message: isEditing
                  ? l10n.disciplineUpdatedDialogMessage
                  : l10n.disciplineSavedDialogMessage,
            );
          } else if (state.status == DisciplinePageStatus.deleted) {
            _showResultDialog(
              context,
              title: l10n.disciplineDeletedDialogTitle,
              message: l10n.disciplineDeletedDialogMessage,
            );
          } else if (state.status == DisciplinePageStatus.error) {
            final errorText =
                (state.errorMessage != null && state.errorMessage!.isNotEmpty)
                ? state.errorMessage!
                : (state.error?.localize(l10n) ??
                      l10n.disciplinesErrorSaveFailed);

            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(errorText),
                  backgroundColor: theme.colorScheme.error,
                ),
              );
            _bloc.add(const DisciplineFeedbackClearedEvent());
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: isTabletCockpit
                  ? _buildCockpitLayout(context)
                  : _buildMobileForm(context),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCockpitLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildSectionBasicInfo(context),
            const SizedBox(height: 16.0),
            _buildSectionAcademicInfo(context),
            const SizedBox(height: 16.0),
            _buildSectionWorkload(context),
            const SizedBox(height: 16.0),
            _buildSectionApprovalRules(context),
          ],
        ).expanded(flex: 7),
        const SizedBox(width: 24.0),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [_buildSectionEvaluations(context)],
        ).expanded(flex: 5),
      ],
    );
  }

  Widget _buildMobileForm(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildSectionBasicInfo(context),
        const SizedBox(height: 16.0),
        _buildSectionAcademicInfo(context),
        const SizedBox(height: 16.0),
        _buildSectionWorkload(context),
        const SizedBox(height: 16.0),
        _buildSectionApprovalRules(context),
        const SizedBox(height: 16.0),
        _buildSectionEvaluations(context),
        const SizedBox(height: 24.0),
      ],
    );
  }

  Widget _buildSectionBasicInfo(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Card(
      elevation: 0.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
        side: BorderSide(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader(
              icon: Icons.edit_note,
              title: l10n.disciplineSectionBasicInfo,
            ),
            const SizedBox(height: 16.0),
            Text(
              l10n.disciplineNameLabel,
              style: AppTextStyle.bold12.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 6.0),
            DisciplineBlocTextSelector(
              selector: (state) => state.disciplineName,
              builder: (context, name) => TextFormField(
                initialValue: name,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.menu_book),
                  hintText: l10n.disciplineNameHint,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                onChanged: (val) =>
                    _bloc.add(DisciplineNameChangeEvent(text: val)),
              ),
            ),
            const SizedBox(height: 14.0),
            Text(
              l10n.disciplineCodeLabel,
              style: AppTextStyle.bold12.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 6.0),
            DisciplineBlocTextSelector(
              selector: (state) => state.disciplineCode,
              builder: (context, code) => TextFormField(
                initialValue: code,
                textCapitalization: TextCapitalization.characters,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.tag),
                  hintText: l10n.disciplineCodeHint,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                onChanged: (val) =>
                    _bloc.add(DisciplineCodeChangeEvent(text: val)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionAcademicInfo(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Card(
      elevation: 0.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
        side: BorderSide(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader(
              icon: Icons.account_balance,
              title: l10n.disciplineSectionAcademicInfo,
            ),
            const SizedBox(height: 16.0),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.disciplineSemesterLabel,
                      style: AppTextStyle.bold12.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 6.0),
                    DisciplineBlocTextSelector(
                      selector: (state) => state.semester,
                      builder: (context, sem) => TextFormField(
                        initialValue: sem,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.date_range),
                          hintText: l10n.disciplineSemesterHint,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        onChanged: (val) =>
                            _bloc.add(DisciplineSemesterChangeEvent(text: val)),
                      ),
                    ),
                  ],
                ).expanded(),
                const SizedBox(width: 12.0),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.disciplineRoomLabel,
                      style: AppTextStyle.bold12.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 6.0),
                    DisciplineBlocTextSelector(
                      selector: (state) => state.room,
                      builder: (context, room) => TextFormField(
                        initialValue: room,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.meeting_room),
                          hintText: l10n.disciplineRoomHint,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        onChanged: (val) =>
                            _bloc.add(DisciplineRoomChangeEvent(text: val)),
                      ),
                    ),
                  ],
                ).expanded(),
              ],
            ),
            const SizedBox(height: 14.0),
            Text(
              l10n.disciplineProfessorLabel,
              style: AppTextStyle.bold12.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 6.0),
            DisciplineBlocTextSelector(
              selector: (state) => state.teacherName,
              builder: (context, teacher) => TextFormField(
                initialValue: teacher,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.person),
                  hintText: l10n.disciplineProfessorHint,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                onChanged: (val) =>
                    _bloc.add(DisciplineTeacherNameChangeEvent(text: val)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionWorkload(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Card(
      elevation: 0.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
        side: BorderSide(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader(
              icon: Icons.schedule,
              title: l10n.disciplineSectionWorkload,
            ),
            const SizedBox(height: 16.0),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.disciplineWorkloadLabel,
                      style: AppTextStyle.bold12.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 6.0),
                    DisciplineBlocTextSelector(
                      selector: (state) => state.workloadHours,
                      builder: (context, workload) => TextFormField(
                        initialValue: workload,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.timer_outlined),
                          hintText: l10n.disciplineWorkloadHint,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        onChanged: (val) =>
                            _bloc.add(DisciplineWorkloadChangeEvent(text: val)),
                      ),
                    ),
                  ],
                ).expanded(),
                const SizedBox(width: 12.0),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.disciplineAbsenceLimitLabel,
                      style: AppTextStyle.bold12.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 6.0),
                    DisciplineBlocTextSelector(
                      selector: (state) => state.absenceLimit,
                      builder: (context, limit) => TextFormField(
                        initialValue: limit,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.event_busy),
                          hintText: l10n.disciplineAbsenceLimitHint,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        onChanged: (val) => _bloc.add(
                          DisciplineAbsenceLimitChangeEvent(text: val),
                        ),
                      ),
                    ),
                  ],
                ).expanded(),
              ],
            ),
            const SizedBox(height: 14.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.disciplineScheduleTimesLabel,
                  style: AppTextStyle.bold12.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                Text(
                  l10n.disciplineOptionalTag,
                  style: AppTextStyle.bold12.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 2.0),
            Text(
              l10n.disciplineScheduleTimesHint,
              style: AppTextStyle.normal12.copyWith(
                color: theme.colorScheme.outline,
              ),
            ),
            const SizedBox(height: 10.0),
            DisciplineBlocTimesSelector(
              selector: (state) => state.scheduleTimes,
              builder: (context, times) => Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                children: [
                  ...times.asMap().entries.map((entry) {
                    return Chip(
                      avatar: Icon(
                        Icons.event_repeat,
                        size: 16.0,
                        color: theme.colorScheme.primary,
                      ),
                      label: Text(entry.value, style: AppTextStyle.normal12),
                      deleteIcon: const Icon(Icons.close, size: 14.0),
                      onDeleted: () => _bloc.add(
                        DisciplineRemoveScheduleTimeEvent(index: entry.key),
                      ),
                    );
                  }),
                  ActionChip(
                    avatar: const Icon(Icons.add, size: 16.0),
                    label: Text(
                      l10n.disciplineAddScheduleChip,
                      style: AppTextStyle.normal12,
                    ),
                    onPressed: () => _showAddScheduleDialog(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionApprovalRules(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Card(
      elevation: 0.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
        side: BorderSide(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader(
              icon: Icons.calculate_outlined,
              title: l10n.disciplineSectionApprovalRules,
            ),
            const SizedBox(height: 16.0),
            Text(
              l10n.disciplineMinimumGradeLabel,
              style: AppTextStyle.bold12.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 6.0),
            DisciplineBlocTextSelector(
              selector: (state) => state.minimumGrade,
              builder: (context, minGrade) => TextFormField(
                initialValue: minGrade,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.star_outline),
                  hintText: l10n.disciplineMinimumGradeHint,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                onChanged: (val) =>
                    _bloc.add(DisciplineMinimumGradeChangeEvent(text: val)),
              ),
            ),
            const SizedBox(height: 14.0),
            Text(
              l10n.disciplineGradingSystemLabel,
              style: AppTextStyle.bold12.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 8.0),
            DisciplineBlocSystemSelector(
              selector: (state) => state.gradingSystem,
              builder: (context, system) => Row(
                children: [
                  _buildSystemOption(
                    context,
                    systemKey: 'arithmetic',
                    title: l10n.disciplineGradingSystemArithmeticTitle,
                    subtitle: l10n.disciplineGradingSystemArithmeticSubtitle,
                    isSelected: system == 'arithmetic',
                  ).expanded(),
                  const SizedBox(width: 8.0),
                  _buildSystemOption(
                    context,
                    systemKey: 'weighted',
                    title: l10n.disciplineGradingSystemWeightedTitle,
                    subtitle: l10n.disciplineGradingSystemWeightedSubtitle,
                    isSelected: system == 'weighted',
                  ).expanded(),
                  const SizedBox(width: 8.0),
                  _buildSystemOption(
                    context,
                    systemKey: 'points',
                    title: l10n.disciplineGradingSystemPointsTitle,
                    subtitle: l10n.disciplineGradingSystemPointsSubtitle,
                    isSelected: system == 'points',
                  ).expanded(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSystemOption(
    BuildContext context, {
    required String systemKey,
    required String title,
    required String subtitle,
    required bool isSelected,
  }) {
    final theme = Theme.of(context);

    return InkWell(
      borderRadius: BorderRadius.circular(12.0),
      onTap: () =>
          _bloc.add(DisciplineGradingSystemChangeEvent(system: systemKey)),
      child: Container(
        padding: const EdgeInsets.all(10.0),
        decoration: BoxDecoration(
          color: isSelected
              ? theme.colorScheme.primary.withValues(alpha: 0.1)
              : theme.colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: isSelected
                ? theme.colorScheme.primary
                : theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
            width: isSelected ? 1.5 : 1.0,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppTextStyle.bold12.copyWith(
                color: isSelected
                    ? theme.colorScheme.primary
                    : theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 2.0),
            Text(
              subtitle,
              style: AppTextStyle.normal12.copyWith(
                fontSize: 10.0,
                color: theme.colorScheme.outline,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionEvaluations(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Card(
      elevation: 0.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
        side: BorderSide(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.disciplineSectionEvaluations,
                      style: AppTextStyle.bold16.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2.0),
                    Text(
                      l10n.disciplineSectionEvaluationsSubtitle,
                      style: AppTextStyle.normal12.copyWith(
                        color: theme.colorScheme.outline,
                      ),
                    ),
                  ],
                ).expanded(),
                IconButton(
                  icon: Container(
                    padding: const EdgeInsets.all(4.0),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: Icon(
                      Icons.add,
                      size: 20.0,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  onPressed: () => _openGradeSheet(context),
                ),
              ],
            ),
            const SizedBox(height: 16.0),
            DisciplineBlocGradesSelector(
              selector: (state) => state.grades,
              builder: (context, grades) {
                if (grades.isEmpty) {
                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24.0),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(16.0),
                      border: Border.all(
                        color: theme.colorScheme.outlineVariant.withValues(
                          alpha: 0.4,
                        ),
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 48.0,
                          height: 48.0,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surface,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.fact_check_outlined,
                            size: 24.0,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: 12.0),
                        Text(
                          l10n.disciplineEvaluationsEmptyTitle,
                          style: AppTextStyle.bold14.copyWith(
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 4.0),
                        Text(
                          l10n.disciplineEvaluationsEmptySubtitle,
                          style: AppTextStyle.normal12.copyWith(
                            color: theme.colorScheme.outline,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16.0),
                        FilledButton.icon(
                          style: FilledButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                          ),
                          onPressed: () => _openGradeSheet(context),
                          icon: const Icon(Icons.add, size: 18.0),
                          label: Text(
                            l10n.disciplineAddFirstEvaluationAction,
                            style: AppTextStyle.bold12,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: grades.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 10.0),
                  itemBuilder: (context, index) {
                    final grade = grades[index];
                    return DisciplineGradeItem(
                      grade: grade,
                      onTap: () => _openGradeSheet(
                        context,
                        grade: grade,
                        editIndex: index,
                      ),
                      onDelete: () => _bloc.add(
                        DisciplineGradeDeleteEvent(code: grade.code),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader({required IconData icon, required String title}) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Icon(icon, size: 20.0, color: theme.colorScheme.primary),
        const SizedBox(width: 8.0),
        Text(
          title,
          style: AppTextStyle.bold16.copyWith(
            color: theme.colorScheme.onSurface,
          ),
        ),
      ],
    );
  }

  Widget _buildDeleteButton(BuildContext context, {bool isCompact = false}) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    return BlocSelector<DisciplineBloc, DisciplinePageState, bool>(
      selector: (state) => state.status == DisciplinePageStatus.loading,
      builder: (context, isLoading) {
        final onPressed = isLoading ? null : () => _confirmDelete(context);

        if (isCompact) {
          return FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: theme.colorScheme.error,
              foregroundColor: theme.colorScheme.onError,
              disabledBackgroundColor: theme.colorScheme.error,
              disabledForegroundColor: theme.colorScheme.onError,
              minimumSize: const Size(0, 48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
            ),
            onPressed: onPressed,
            icon: const Icon(Icons.delete_outline, size: 20.0),
            label: Text(l10n.disciplineDeleteAction, style: AppTextStyle.bold14),
          );
        }

        return IconButton(
          style: IconButton.styleFrom(
            backgroundColor: theme.colorScheme.error,
            foregroundColor: theme.colorScheme.onError,
            disabledBackgroundColor: theme.colorScheme.error,
            disabledForegroundColor: theme.colorScheme.onError,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
          ),
          icon: const Icon(Icons.delete_outline, size: 20.0),
          tooltip: l10n.disciplineDeleteTooltip,
          onPressed: onPressed,
        );
      },
    );
  }

  Widget _buildSaveButton(
    BuildContext context, {
    bool isCompact = false,
    bool isEditing = false,
  }) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    return BlocSelector<DisciplineBloc, DisciplinePageState, bool>(
      selector: (state) => state.status == DisciplinePageStatus.loading,
      builder: (context, isSaving) {
        final onPressed = isSaving
            ? null
            : () => _confirmSave(context, isEditing: isEditing);
        final icon = isSaving
            ? SizedBox(
                width: 18.0,
                height: 18.0,
                child: CircularProgressIndicator(
                  strokeWidth: 2.0,
                  color: theme.colorScheme.onPrimary,
                ),
              )
            : const Icon(Icons.save, size: 20.0);

        if (isCompact) {
          return FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: theme.colorScheme.primary,
              foregroundColor: theme.colorScheme.onPrimary,
              disabledBackgroundColor: theme.colorScheme.primary,
              disabledForegroundColor: theme.colorScheme.onPrimary,
              minimumSize: const Size(0, 48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
            ),
            onPressed: onPressed,
            icon: icon,
            label: Text(l10n.disciplineSaveAction, style: AppTextStyle.bold14),
          );
        }

        return IconButton(
          style: IconButton.styleFrom(
            backgroundColor: theme.colorScheme.primary,
            foregroundColor: theme.colorScheme.onPrimary,
            disabledBackgroundColor: theme.colorScheme.primary,
            disabledForegroundColor: theme.colorScheme.onPrimary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
          ),
          icon: icon,
          tooltip: l10n.disciplineSaveTooltip,
          onPressed: onPressed,
        );
      },
    );
  }

  Widget _buildCompactBottomBar(
    BuildContext context, {
    required bool isEditing,
  }) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            if (isEditing) ...[
              _buildDeleteButton(context, isCompact: true).expanded(),
              const SizedBox(width: 12.0),
            ],
            _buildSaveButton(
              context,
              isCompact: true,
              isEditing: isEditing,
            ).expanded(),
          ],
        ),
      ),
    );
  }

  void _confirmSave(BuildContext context, {required bool isEditing}) {
    final l10n = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          isEditing
              ? l10n.disciplineConfirmUpdateTitle
              : l10n.disciplineConfirmSaveTitle,
          style: AppTextStyle.bold16,
        ),
        content: Text(
          isEditing
              ? l10n.disciplineConfirmUpdateMessage
              : l10n.disciplineConfirmSaveMessage,
          style: AppTextStyle.normal14,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.disciplineCancelAction),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              _bloc.add(const DisciplineSaveEvent());
            },
            child: Text(
              isEditing
                  ? l10n.disciplineUpdateAction
                  : l10n.disciplineSaveAction,
            ),
          ),
        ],
      ),
    );
  }

  void _showResultDialog(
    BuildContext context, {
    required String title,
    required String message,
  }) {
    final l10n = AppLocalizations.of(context);
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: Text(title, style: AppTextStyle.bold16),
        content: Text(message, style: AppTextStyle.normal14),
        actions: [
          FilledButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              context.pop();
            },
            child: Text(l10n.disciplineOkAction),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          l10n.disciplineConfirmDeleteTitle,
          style: AppTextStyle.bold16,
        ),
        content: Text(
          l10n.disciplineConfirmDeleteMessage,
          style: AppTextStyle.normal14,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.disciplineCancelAction),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: theme.colorScheme.error,
              foregroundColor: theme.colorScheme.onError,
            ),
            onPressed: () {
              Navigator.of(ctx).pop();
              _bloc.add(const DisciplineDeleteEvent());
            },
            child: Text(l10n.disciplineDeleteAction),
          ),
        ],
      ),
    );
  }
}
