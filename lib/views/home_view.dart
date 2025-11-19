import 'package:flutter/material.dart';
import '../controllers/repas_controller.dart';
import '../widgets/add_repas_view.dart';
import '../widgets/repas_list_view.dart';


class HomeView extends StatelessWidget {
  HomeView({super.key}); // Ajout du key

  final RepasController controller = RepasController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Gestion des repas")),
      body: RepasListView(controller: controller),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddRepasView(controller: controller),
            ),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
