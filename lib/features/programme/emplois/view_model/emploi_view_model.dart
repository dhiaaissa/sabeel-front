import 'package:flutter/material.dart';
import '../model/emploi_model.dart';

class EmploiViewModel extends ChangeNotifier {
  final List<EmploiModel> _emplois = [
    EmploiModel(title: 'Électricien', experience: '3 Ans d\'expérience', points: '500'),
    EmploiModel(title: 'Menuisier', experience: '3 Ans d\'expérience', points: '500'),
    EmploiModel(title: 'Menuisier', experience: '3 Ans d\'expérience', points: '500'),
      EmploiModel(title: 'Menuisier', experience: '3 Ans d\'expérience', points: '500'),
          EmploiModel(title: 'Menuisier', experience: '3 Ans d\'expérience', points: '500'),

  ];

  List<EmploiModel> get emplois => _emplois;
}
