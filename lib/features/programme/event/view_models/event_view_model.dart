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

  LinearGradient getCategoryGradient(String category) {
    switch (category) {
      case 'conference':
        return const LinearGradient(
          colors: [
             // Equivalent to #D9D9D900
            Color(0xFFAF00ED), // Equivalent to #AF00ED
            Color(0xFF73009C), // Equivalent to #73009C
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'exhibition':
        return const LinearGradient(
          colors: [
            // Equivalent to #D9D9D900
            Color(0xFF7086FF), // Equivalent to #7086FF
            Color(0xFF263DF1), // Equivalent to #263DF1
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'workshop':
        return const LinearGradient(
          colors: [
           
            Color(0xFFFFBD6D), // Equivalent to #FFBD6D
            Color(0xFFF08C15), // Equivalent to #F08C15
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      default:
        return LinearGradient(
          colors: [
            Colors.grey.shade200,
            Colors.grey,
            Colors.grey.shade800,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
    }
  }
}