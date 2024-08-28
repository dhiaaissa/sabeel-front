import 'package:flutter/material.dart';
import 'package:sabeel/features/programme/event/model/event_model.dart';
import 'package:sabeel/services/event_service.dart';

class EventProvider with ChangeNotifier {
  final EventService _eventService = EventService();

  List<EventModel> _events = [];
  int _currentPage = 0;
  int _totalPages = 1;
  bool _isLoading = false;
  String? _errorMessage;

  List<EventModel> get events => _events;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  int get currentPage => _currentPage;
  int get totalPages => _totalPages;

  Future<void> fetchEvents({String? criteria, int page = 0, int size = 20, required String authToken}) async {
    _isLoading = true;
    notifyListeners();

    try {
      final result = await _eventService.getEvents(criteria: criteria, page: page, size: size, authToken: authToken);
      _events = result['events'];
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

  void nextPage(String authToken) {
    if (_currentPage < _totalPages - 1) {
      fetchEvents(page: _currentPage + 1, authToken: authToken);
    }
  }

  void previousPage(String authToken) {
    if (_currentPage > 0) {
      fetchEvents(page: _currentPage - 1, authToken: authToken);
    }
  }
}
