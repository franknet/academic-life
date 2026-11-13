import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_bloc.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_event.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_selectors.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_state.dart';
import 'package:academic_life/features/disciplines/presentation/components/discipline_grade_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DisciplinePage extends StatefulWidget {
  const new({super.key});

  @override
  State<DisciplinePage> createState() => _DisciplinePageState();
}

class _DisciplinePageState extends State<DisciplinePage> {
  late DisciplineBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = context.read<DisciplineBloc>();
    _bloc.add(DisciplineFetchEvent());
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: BlocListener<DisciplineBloc, DisciplinePageState>(
        listener: (context, state) {
          if (state.status == DisciplinePageStatus.error) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Erro ao salvar disciplina")),
            );
          }
        },
        child: _buildContent(),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _bloc.add(DisciplineAddGradeEvent());
        },
        icon: Icon(Icons.add),
        label: const Text("Adicionar nota"),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() => AppBar(
    title: const Text("Nova disciplina"),
    actions: [
      TextButton.icon(
        onPressed: () {},
        label: const Text("Salvar"),
        icon: Icon(Icons.check),
      ),
    ],
  );

  Widget _buildContent() => CustomScrollView(
    slivers: [
      SliverList.list(
        children: [
          ListTile(title: const Text("Dados da disciplina")),

          _buildDisciplineNameField(),

          SizedBox(height: 16),

          _buildTeacherNameField(),

          ListTile(title: const Text("Notas")),
        ],
      ),
      _buildGradesList(),
    ],
  ).withPadding(const EdgeInsetsGeometry.symmetric(horizontal: 16)).safeArea();

  Widget _buildDisciplineNameField() => DisciplineBlocTextSelector(
    selector: (state) => state.disciplineName,
    builder: (context, disciplineName) => TextFormField(
      initialValue: disciplineName,
      decoration: const InputDecoration(
        hintText: "Nome disciplina",
        border: OutlineInputBorder(),
      ),
      onChanged: (value) {
        _bloc.add(DisciplineNameChangeEvent(text: value));
      },
    ),
  );

  Widget _buildTeacherNameField() => DisciplineBlocTextSelector(
    selector: (state) => state.teacherName,
    builder: (context, teacherName) => TextFormField(
      initialValue: teacherName,
      decoration: const InputDecoration(
        hintText: "Nome professor",
        border: OutlineInputBorder(),
      ),
      onChanged: (value) {
        _bloc.add(DisciplineTeacherNameChangeEvent(text: value));
      },
    ),
  );

  Widget _buildGradesList() => DisciplineBlocGradesSelector(
    selector: (state) => state.grades,
    builder: (context, grades) => SliverList.builder(
      itemCount: grades.length,
      itemBuilder: (context, index) => DisciplineGradeItem(
        key: ValueKey(grades[index].code),
        grade: grades[index],
        onDelete: () {
          _bloc.add(DisciplineGradeDeleteEvent(code: grades[index].code));
        },
        onEdited: (label, grade, weight) {
          _bloc.add(
            DisciplineGradeEditEvent(
              index: index,
              label: label,
              grade: grade,
              weight: weight,
            ),
          );
        },
      ).withMargin(const EdgeInsets.only(bottom: 16)),
    ),
  );
}
