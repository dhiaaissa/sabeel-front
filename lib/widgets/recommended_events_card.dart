import 'package:flutter/material.dart';
import 'package:sabeel/features/programme/event/model/event_model.dart';
import 'package:sabeel/widgets/event_card.dart';

class RecommendedEventsCard extends StatelessWidget {
  const RecommendedEventsCard({super.key});

  @override
  Widget build(BuildContext context) {
    List<EventModel> events = [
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
    ];

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Événements recommandés',
                  style: TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    // Handle 'Voir tout' tap
                  },
                  child: const Text(
                    'Voir tout',
                    style: TextStyle(
                      color: Color(0xFF6C33DB),
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8.0),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: events.map((event) {
                  return EventCard(
                    event: event,
                    onPressed: () {
                      // Handle button press
                    },
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
