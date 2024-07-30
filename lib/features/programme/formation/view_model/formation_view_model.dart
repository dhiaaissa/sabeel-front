import 'package:flutter/material.dart';
import 'package:sabeel/features/programme/formation/model/formation_model.dart';

class FormationViewModel extends ChangeNotifier {
  List<FormationModel> _formations = [];

  List<FormationModel> get formations => _formations;

  FormationViewModel() {
    _fetchFormations();
  }

  void _fetchFormations() {
    _formations = [
      FormationModel(
        title: 'Intégration Sociale',
        subtitle: 'Apprenez à vous intégrer socialement',
        whatYouWillLearn: [
          'Comprendre les bases de l\'intégration sociale',
          'Techniques de communication efficaces',
          'Gestion des conflits'
        ],
        courseContent: [
          'Introduction à l\'intégration sociale',
          'Atelier pratique'
        ],
        description: 'Cette formation vous aidera à comprendre les bases de l\'intégration sociale...',
        points: "500",
      ),
      FormationModel(
        title: 'Langage du Corps',
        subtitle: 'Maîtrisez le langage du corps pour une meilleure communication',
        whatYouWillLearn: [
          'Lire les expressions faciales',
          'Comprendre le langage corporel',
          'Utiliser le langage corporel pour influencer'
        ],
        courseContent: [
          'Introduction au langage corporel',
          'Lecture des expressions faciales',
          'Atelier pratique'
        ],
        description: 'Cette formation vous permettra de maîtriser le langage du corps...',
        points: "500",
      ),
      // Add more FormationModel instances here
    ];
    notifyListeners();
  }
}
