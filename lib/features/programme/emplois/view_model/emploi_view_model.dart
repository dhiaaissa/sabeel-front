import 'package:flutter/material.dart';

import 'package:sabeel/features/programme/emplois/model/job_offer_model.dart';
import 'package:sabeel/services/job_service.dart';

class JobProvider with ChangeNotifier {
  final JobService _jobService = JobService();

  List<JobOffer> _jobOffers = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<JobOffer> get jobOffers => _jobOffers;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchJobOffers({String? criteria, int page = 0, int size = 10}) async {
    _isLoading = true;
    notifyListeners();

    try {
      _jobOffers = await _jobService.getJobOffers(criteria: criteria, page: page, size: size);
      _errorMessage = null;
    } catch (error) {
      _errorMessage = error.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
