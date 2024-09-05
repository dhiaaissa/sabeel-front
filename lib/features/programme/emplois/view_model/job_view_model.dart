import 'package:flutter/material.dart';
import 'package:sabeel/features/auth/view_models/user_view_model.dart';
import 'package:sabeel/features/programme/emplois/model/job_offer_model.dart';
import 'package:sabeel/services/job_service.dart';

class JobProvider with ChangeNotifier {
  final JobService _jobService = JobService();

  List<JobOffer> _jobOffers = [];
  List<JobOffer> _recommendedJobs = []; // Store recommended jobs
  int _currentPage = 0;
  int _totalPages = 1;
  bool _isLoading = false;
  String? _errorMessage;

  List<JobOffer> get jobOffers => _jobOffers;
  List<JobOffer> get recommendedJobs => _recommendedJobs; // Expose recommended jobs
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  int get currentPage => _currentPage;
  int get totalPages => _totalPages;

  Future<void> fetchJobOffers({String? criteria, int page = 0, int size = 20}) async {
    _isLoading = true;
    notifyListeners();

    try {
      final result = await _jobService.getJobOffers(criteria: criteria, page: page, size: size);
      _jobOffers = result['offers'];
      _currentPage = result['currentPage'];
      _totalPages = result['totalPages'];
      _errorMessage = null;
    } catch (error) {
      _errorMessage = error.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
Future<void> fetchRecommendedJobs(AuthProvider authProvider) async {
    _isLoading = true;
    notifyListeners();

    try {
      final String authToken = authProvider.token;
      

      // Fetch recommended jobs using the token
      final List<JobOffer> recommendedJobs = await _jobService.getRecommendedJobs(authToken);
   
      _recommendedJobs = recommendedJobs;
      _errorMessage = null;
    } catch (error) {
      _errorMessage = error.toString();
      print('Error fetching recommended jobs: $_errorMessage'); // Debug print
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }


  void nextPage() {
    if (_currentPage < _totalPages - 1) {
      fetchJobOffers(page: _currentPage + 1);
    }
  }

  void previousPage() {
    if (_currentPage > 0) {
      fetchJobOffers(page: _currentPage - 1);
    }
  }
}
