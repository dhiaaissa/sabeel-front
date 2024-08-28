import 'package:flutter/material.dart';
import 'package:sabeel/features/programme/formation/model/training_model.dart';
import 'package:sabeel/services/training_services.dart';

class TrainingProvider with ChangeNotifier {
  final TrainingService _trainingService = TrainingService();

  List<TrainingModel> _trainings = [];
  int _currentPage = 0;
  int _totalPages = 1;
  bool _isLoading = false;
  String? _errorMessage;

  List<TrainingModel> get trainings => _trainings;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  int get currentPage => _currentPage;
  int get totalPages => _totalPages;

  Future<void> fetchTrainings({
    required String authToken,
    String? criteria,
    int page = 0,
    int size = 20,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      print("Fetching trainings with token: $authToken"); // Debug: Print token before fetching trainings

      final result = await _trainingService.getTrainings(
        criteria: criteria,
        page: page,
        size: size,
        authToken: authToken,
      );

      _trainings = result['trainings'];
      _currentPage = result['currentPage'];
      _totalPages = result['totalPages'];
      _errorMessage = null;

      print("Trainings fetched successfully."); // Debug: Confirm successful fetch
    } catch (error) {
      _errorMessage = error.toString();
      print("Error fetching trainings: $_errorMessage"); // Debug: Print error message if fetch fails
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
