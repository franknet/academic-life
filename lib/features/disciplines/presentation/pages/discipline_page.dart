import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/domain/entities/grade_entity.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_bloc.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_event.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_selectors.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_state.dart';
import 'package:academic_life/features/disciplines/presentation/components/discipline_color_selector.dart';
import 'package:academic_life/features/disciplines/presentation/components/discipline_grade_item.dart';
import 'package:academic_life/features/disciplines/presentation/components/new_grade_bottom_sheet.dart';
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

  void _openAddGradeSheet(BuildContext context, {GradeEntity? grade}) {
    final screenWidth = MediaQuery.sizeOf(context).width;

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
              onSave: (newGrade) {
                _bloc.add(DisciplineAddGradeEvent(grade: newGrade));
              },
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
        builder: (sheetContext) => NewGradeBottomSheet(
          initialGrade: grade,
          onSave: (newGrade) {
            _bloc.add(DisciplineAddGradeEvent(grade: newGrade));
          },
        ),
      );
    }
  }

  void _showAddScheduleDialog(BuildContext context) {
    final controller = TextEditingController(text: 'Quarta: 19:00 - 21:40');
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Adicionar Horário', style: AppTextStyle.bold16),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'Ex: Terça: 14:00 - 16:30',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                _bloc.add(
                  DisciplineAddScheduleTimeEvent(time: controller.text.trim()),
                );
              }
              Navigator.of(ctx).pop();
            },
            child: const Text('Adicionar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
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
                isEditing ? 'Editar Disciplina' : 'Nova Disciplina',
                style: AppTextStyle.bold20,
              ),
              Text(
                isEditing
                    ? 'Atualize as informações da matéria'
                    : 'Preencha as informações da matéria',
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
                    '2024.2 - Semestre Vigente',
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
              _buildDeleteButton(context)
                  .withPadding(const EdgeInsets.only(right: 8.0)),
            _buildSaveButton(context, isEditing: isEditing)
                .withPadding(const EdgeInsets.only(right: 16.0)),
          ],
        ],
      ),
      bottomNavigationBar: isCompact
          ? _buildCompactBottomBar(context, isEditing: isEditing)
          : null,
      body: BlocListener<DisciplineBloc, DisciplinePageState>(
        listener: (context, state) {
          if (state.status == DisciplinePageStatus.success) {
            _showResultDialog(
              context,
              title: isEditing ? 'Disciplina Atualizada' : 'Disciplina Salva',
              message: isEditing
                  ? 'Disciplina atualizada com sucesso!'
                  : 'Disciplina salva com sucesso!',
            );
          } else if (state.status == DisciplinePageStatus.deleted) {
            _showResultDialog(
              context,
              title: 'Disciplina Excluída',
              message: 'Disciplina excluída com sucesso!',
            );
          } else if (state.status == DisciplinePageStatus.error) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Erro ao salvar disciplina')),
            );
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
        // Left Column (Sections 1-4)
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

        // Right Column (Avaliações & Notas Cockpit Panel)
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
              title: 'Identificação Básica',
            ),
            const SizedBox(height: 16.0),
            Text(
              'Nome da Disciplina *',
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
                  hintText: 'Ex: Cálculo Diferencial e Integral I',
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
              'Código / Sigla',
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
                  hintText: 'Ex: MAT011',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                onChanged: (val) =>
                    _bloc.add(DisciplineCodeChangeEvent(text: val)),
              ),
            ),
            const SizedBox(height: 14.0),
            Text(
              'Cor de Identificação',
              style: AppTextStyle.bold12.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 2.0),
            Text(
              'Usada para destacar eventos, notas e tarefas na sua grade',
              style: AppTextStyle.normal12.copyWith(
                color: theme.colorScheme.outline,
              ),
            ),
            const SizedBox(height: 10.0),
            DisciplineBlocColorSelector(
              selector: (state) => state.color,
              builder: (context, color) => DisciplineColorSelector(
                selectedColor: color,
                onColorSelected: (c) =>
                    _bloc.add(DisciplineColorChangeEvent(color: c)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionAcademicInfo(BuildContext context) {
    final theme = Theme.of(context);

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
              title: 'Informações Acadêmicas',
            ),
            const SizedBox(height: 16.0),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Período / Semestre',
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
                          hintText: 'Ex: 2024.2 ou 1º Semestre',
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
                      'Sala / Bloco / Turma',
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
                          hintText: 'Ex: Sala 304 - Bloco B',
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
              'Nome do Docente / Professor',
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
                  hintText: 'Ex: Prof. Roberto Guimarães',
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
              title: 'Carga Horária & Presença',
            ),
            const SizedBox(height: 16.0),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Carga Total',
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
                          hintText: 'Ex: 60h',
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
                      'Limite de Faltas',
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
                          hintText: 'Ex: 15 faltas ou 25%',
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
                  'Horários Semanais das Aulas',
                  style: AppTextStyle.bold12.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                Text(
                  'Opcional',
                  style: AppTextStyle.bold12.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 2.0),
            Text(
              'Configure os dias de encontro para receber lembretes automáticos',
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
                    label: const Text(
                      'Adicionar horário',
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
              title: 'Regras de Aprovação',
            ),
            const SizedBox(height: 16.0),
            Text(
              'Média Mínima para Aprovação',
              style: AppTextStyle.bold12.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 6.0),
            DisciplineBlocTextSelector(
              selector: (state) => state.minimumGrade.toString(),
              builder: (context, minGrade) => TextFormField(
                initialValue: minGrade,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.star_outline),
                  hintText: 'Ex: 7.0',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                onChanged: (val) {
                  final grade = double.tryParse(val) ?? 7.0;
                  _bloc.add(DisciplineMinimumGradeChangeEvent(grade: grade));
                },
              ),
            ),
            const SizedBox(height: 14.0),
            Text(
              'Sistema de Avaliação',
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
                    key: 'arithmetic',
                    title: 'Média Simples',
                    subtitle: 'Soma dividida pelo total',
                    isSelected: system == 'arithmetic',
                  ).expanded(),
                  const SizedBox(width: 8.0),
                  _buildSystemOption(
                    context,
                    key: 'weighted',
                    title: 'Ponderada',
                    subtitle: 'Pesos atribuídos a cada prova',
                    isSelected: system == 'weighted',
                  ).expanded(),
                  const SizedBox(width: 8.0),
                  _buildSystemOption(
                    context,
                    key: 'points',
                    title: 'Cumulativa',
                    subtitle: 'Acúmulo de pontos corridos',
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
    required String key,
    required String title,
    required String subtitle,
    required bool isSelected,
  }) {
    final theme = Theme.of(context);

    return InkWell(
      borderRadius: BorderRadius.circular(12.0),
      onTap: () => _bloc.add(DisciplineGradingSystemChangeEvent(system: key)),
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
                      'Avaliações & Notas',
                      style: AppTextStyle.bold16.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2.0),
                    Text(
                      'Adicione as provas, trabalhos e notas do semestre',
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
                  onPressed: () => _openAddGradeSheet(context),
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
                        style: BorderStyle.solid,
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
                          'Nenhuma avaliação cadastrada ainda',
                          style: AppTextStyle.bold14.copyWith(
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 4.0),
                        Text(
                          'Você poderá adicionar provas parciais, trabalhos, seminários e pesos a qualquer momento do semestre.',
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
                          onPressed: () => _openAddGradeSheet(context),
                          icon: const Icon(Icons.add, size: 18.0),
                          label: const Text(
                            'Adicionar Primeira Avaliação',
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
            label: const Text('Excluir', style: AppTextStyle.bold14),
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
          tooltip: 'Excluir disciplina',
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
            label: const Text('Salvar', style: AppTextStyle.bold14),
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
          tooltip: 'Salvar disciplina',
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
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          isEditing ? 'Atualizar Disciplina' : 'Salvar Disciplina',
          style: AppTextStyle.bold16,
        ),
        content: Text(
          isEditing
              ? 'Deseja salvar as alterações desta disciplina?'
              : 'Deseja salvar esta nova disciplina?',
          style: AppTextStyle.normal14,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              _bloc.add(const DisciplineSaveEvent());
            },
            child: Text(isEditing ? 'Atualizar' : 'Salvar'),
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
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Excluir Disciplina', style: AppTextStyle.bold16),
        content: const Text(
          'Tem certeza que deseja excluir esta disciplina?',
          style: AppTextStyle.normal14,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancelar'),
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
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
  }
}
