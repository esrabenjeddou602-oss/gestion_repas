import '../models/repas.dart';

class RepasController {
  // Liste de repas (exemple)
  final List<Repas> _repasList = [];

  // Récupérer la liste des repas
  List<Repas> getRepasList() {
    return _repasList;
  }

  // Ajouter un repas
  void addRepas(Repas repas) {
    _repasList.add(repas);
  }

  // Supprimer un repas
  void deleteRepas(Repas repas) {
    _repasList.remove(repas);
  }
}
