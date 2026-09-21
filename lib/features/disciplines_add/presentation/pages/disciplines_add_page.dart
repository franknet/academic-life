import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/disciplines_add/presentation/bloc/disciplines/disciplines_bloc.dart';
import 'package:academic_life/features/disciplines_add/presentation/bloc/disciplines/disciplines_state.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DisciplinesAddPage extends StatelessWidget {
  const DisciplinesAddPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Adicionar Disciplina'),
        actions: [TextButton(onPressed: () {}, child: const Text('Salvar'))],
      ),
      body: BlocBuilder<DisciplinesBloc, DisciplinesState>(
        builder: (context, state) {
          return CustomScrollView(
            slivers: [
              SliverList(
                delegate: SliverChildListDelegate([
                  TextField(
                    decoration: const InputDecoration(
                      labelText: 'Nome da Disciplina',
                    ),
                  ).withPadding(const EdgeInsets.symmetric(horizontal: 16.0)),

                  TextField(
                    decoration: const InputDecoration(
                      labelText: 'Código da Disciplina',
                    ),
                  ).withPadding(const EdgeInsets.symmetric(horizontal: 16.0)),

                  TextField(
                    decoration: const InputDecoration(labelText: 'Professor'),
                  ).withPadding(const EdgeInsets.symmetric(horizontal: 16.0)),
                ]),
              ),

              PinnedHeaderSliver(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Notas:', style: AppTextStyle.bold16),

                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () {
                        // Ação para adicionar uma nova disciplina
                      },
                    ),
                  ],
                ).withPadding(const EdgeInsets.symmetric(horizontal: 16.0)),
              ),
            ],
          ).safeArea();
        },
      ),
    );
  }
}
