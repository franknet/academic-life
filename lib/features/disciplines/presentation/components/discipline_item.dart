import 'package:flutter/material.dart';

class DisciplineItem extends StatelessWidget {
  const DisciplineItem({
    super.key,
    required this.index,
    required this.onPressed,
  });

  final int index;
  final Function onPressed;

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      shape: Border.all(color: Colors.transparent),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Disciplina ${index + 1}'),
          IconButton(icon: const Icon(Icons.add), onPressed: () => onPressed()),
        ],
      ),

      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              onPressed: () {
                // Ação para o botão "Editar"
              },
              child: const Text('Editar'),
            ),
            ElevatedButton(
              onPressed: () {
                // Ação para o botão "Excluir"
              },
              child: const Text('Excluir'),
            ),
          ],
        ),
      ],
    );
  }
}
