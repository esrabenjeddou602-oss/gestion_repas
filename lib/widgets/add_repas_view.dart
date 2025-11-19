import 'package:flutter/material.dart';
import '../controllers/repas_controller.dart';

class AddRepasView extends StatelessWidget {
  final RepasController controller;

  const AddRepasView({required this.controller, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ajouter un repas")),
      body: Center(child: Text("Formulaire pour ajouter un repas")),
    );
  }
}
