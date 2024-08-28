import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/features/programme/event/model/event_model.dart';
import 'package:sabeel/features/programme/event/view_models/event_view_model.dart';
import 'package:sabeel/features/programme/event/views/event_detail_page.dart';
import 'package:sabeel/widgets/event_card.dart';
import 'package:sabeel/widgets/search_bar.dart' as custom;

class EventsTab extends StatelessWidget {
  const EventsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<EventProvider>(
      builder: (context, eventProvider, child) {
        if (eventProvider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (eventProvider.errorMessage != null) {
          return Center(child: Text('Error: ${eventProvider.errorMessage}'));
        } else {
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
                    itemCount: eventProvider.events.length,
                    itemBuilder: (context, index) {
                      final event = eventProvider.events[index];
                      return EventCard(
                        event: event,
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => EventDetailPage(event: event),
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
      },
    );
  }
}
