import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/disciplines/presentation/components/discipline_item.dart';
import 'package:academic_life/features/disciplines/presentation/components/disiciplines_insight_item.dart';
import 'package:academic_life/main_navigation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DisciplinesPage extends StatefulWidget {
  const new({super.key});

  @override
  State<DisciplinesPage> createState() => _DisciplinesPageState();
}

class _DisciplinesPageState extends State<DisciplinesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Disciplinas'),
        actions: [
          IconButton(icon: const Icon(Icons.upload), onPressed: () {}),

          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => context.push(MainNavigation.disciplinesAdd),
          ),
        ],
      ),

      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            toolbarHeight: 80.0,
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 8.0,
              children: [
                DisiciplinesInsightItem(
                  title: "Média Geral",
                  value: "8,7",
                ).expanded(),
                DisiciplinesInsightItem(
                  title: "Aprovados",
                  value: "1",
                ).expanded(),
                DisiciplinesInsightItem(
                  title: "Reprovados",
                  value: "0",
                ).expanded(),
              ],
            ),
            centerTitle: false,
          ),

          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              return DisciplineItem(index: index, onPressed: () {});
            }, childCount: 5),
          ),
        ],
      ).safeArea(),
    );
  }
}
