import 'package:flutter/material.dart';
import 'package:sabeel/features/programme/event/model/event_model.dart';
import 'package:sabeel/widgets/event_card.dart';

class EventsTab extends StatelessWidget {
  final List<EventModel> events;

  const EventsTab({super.key, required this.events});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16.0,
          mainAxisSpacing: 16.0,
          childAspectRatio: 0.9, // Adjusted to ensure proper layout
        ),
        itemCount: events.length,
        itemBuilder: (context, index) {
          return EventCard(
            event: events[index],
            onPressed: () {
              // Handle button press
            },
          );
        },
      ),
    );
  }
}
