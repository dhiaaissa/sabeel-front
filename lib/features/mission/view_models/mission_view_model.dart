import 'package:flutter/material.dart';
import 'package:sabeel/features/mission/models/mission_model.dart';
import 'package:sabeel/services/mission_service.dart';

class MissionProvider with ChangeNotifier {
  final MissionService _missionService = MissionService();

  List<Mission> _missions = [];
  int _currentPage = 0;
  int _totalPages = 1;
  bool _isLoading = false;
  String? _errorMessage;

  List<Mission> get missions => _missions;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  int get currentPage => _currentPage;
  int get totalPages => _totalPages;

  Future<void> fetchMissions({String? criteria, int page = 0, int size = 20}) async {
    _isLoading = true;
    notifyListeners();
    print('Fetching missions from provider...');

    try {
      final result = await _missionService.getMissions(criteria: criteria, page: page, size: size);
      print('Fetched missions result: $result');

      _missions = result['missions'];
      _currentPage = result['currentPage'];
      _totalPages = result['totalPages'];
      _errorMessage = null;

      if (_missions.isEmpty) {
        print('No missions found.');
      } else {
        print('Missions loaded successfully.');
      }
    } catch (error) {
      _errorMessage = error.toString();
      print('Error in provider: $_errorMessage');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void nextPage() {
    if (_currentPage < _totalPages - 1) {
      fetchMissions(page: _currentPage + 1);
    }
  }

  void previousPage() {
    if (_currentPage > 0) {
      fetchMissions(page: _currentPage - 1);
    }
  }
}
