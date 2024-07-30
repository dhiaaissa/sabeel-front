import 'package:flutter/material.dart';
import 'package:sabeel/features/programme/event/model/event_model.dart';

class EventViewModel extends ChangeNotifier {
  List<EventModel> _events = [];

  List<EventModel> get events => _events;

  EventViewModel() {
    _fetchEvents();
  }

  void _fetchEvents() {
    _events = [
      EventModel(
        title: 'Intégration JCI',
        location: 'Bâtiment IAC',
        time: '10:00AM - 12:00AM',
        category: 'conference', 
      ),
      EventModel(
        title: 'bibliothèque humaine',
        location: 'Bâtiment IAC',
        time: '10:00AM - 12:00AM',
        category: 'exhibition', 
      ),
      EventModel(
        title: 'Integration ABC',
        location: 'Bâtiment IAC',
        time: '10:00AM - 12:00AM',
        category: 'workshop', 
      ),
        EventModel(
        title: 'Intégration JCI',
        location: 'Bâtiment IAC',
        time: '10:00AM - 12:00AM',
        category: 'conference', 
      ),
      EventModel(
        title: 'bibliothèque humaine',
        location: 'Bâtiment IAC',
        time: '10:00AM - 12:00AM',
        category: 'exhibition', 
      ),
      EventModel(
        title: 'Integration ABC',
        location: 'Bâtiment IAC',
        time: '10:00AM - 12:00AM',
        category: 'workshop', 
      ),
       EventModel(
        title: 'bibliothèque humaine',
        location: 'Bâtiment IAC',
        time: '10:00AM - 12:00AM',
        category: 'exhibition', 
      ),
       EventModel(
        title: 'bibliothèque humaine',
        location: 'Bâtiment IAC',
        time: '10:00AM - 12:00AM',
        category: 'exhibition', 
      ),
    ];
    notifyListeners();
  }

  Color getCategoryColor(String category) {
    switch (category) {
      case 'conference':
        return Colors.purple;
      case 'exhibition':
        return Colors.blue;
      case 'workshop':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
}
