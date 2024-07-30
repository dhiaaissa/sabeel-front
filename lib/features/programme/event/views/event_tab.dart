import 'package:flutter/material.dart';
import 'package:sabeel/features/programme/event/model/event_model.dart';
import 'package:sabeel/features/programme/event/views/event_detail_page.dart';
import 'package:sabeel/widgets/event_card.dart';
import 'package:sabeel/widgets/search_bar.dart' as custom;

class EventsTab extends StatelessWidget {
  final List<EventModel> events;

  const EventsTab({super.key, required this.events});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: custom.SearchBar(),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16.0,
                mainAxisSpacing: 16.0,
                childAspectRatio: 0.9,
              ),
              itemCount: events.length,
              itemBuilder: (context, index) {
                return EventCard(
                  event: events[index],
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EventDetailPage(
                          event: events[index], // Pass the selected event here
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
