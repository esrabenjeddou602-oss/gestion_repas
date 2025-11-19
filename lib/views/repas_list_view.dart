import 'package:flutter/material.dart';
import '../controllers/repas_controller.dart';

class RepasListView extends StatelessWidget {
  final RepasController controller;

  const RepasListView({required this.controller, super.key});

  @override
  Widget build(BuildContext context) {
    final repasList = controller.getRepasList(); // récupère la liste des repas depuis le controller

    if (repasList.isEmpty) {
      return const Center(
        child: Text("Aucun repas disponible."),
      );
    }

    return ListView.builder(
      itemCount: repasList.length,
      itemBuilder: (context, index) {
        final repas = repasList[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
          child: ListTile(
            title: Text(repas.nom), // assumes que Repas a un champ 'nom'
            subtitle: Text(repas.description ?? ""), // assumes qu'il peut y avoir une description
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                controller.deleteRepas(repas); // supprime le repas via le controller
                // Optionnel : force rebuild
                (context as Element).markNeedsBuild();
              },
            ),
          ),
        );
      },
    );
  }
}
