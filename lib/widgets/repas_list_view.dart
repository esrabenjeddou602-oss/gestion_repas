import 'package:flutter/material.dart';
import '../controllers/repas_controller.dart';

class RepasListView extends StatelessWidget {
  final RepasController controller;

  const RepasListView({required this.controller, super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ListTile(title: Text("Repas 1")),
        ListTile(title: Text("Repas 2")),
        // Ici tu peux remplacer par tes vrais repas depuis le controller
      ],
    );
  }
}
