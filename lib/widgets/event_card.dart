import 'package:flutter/material.dart';
import 'package:sabeel/features/programme/event/model/event_model.dart';
import 'package:sabeel/features/programme/event/view_models/event_view_model.dart';

class EventCard extends StatelessWidget {
  final EventModel event;
  final VoidCallback onPressed;

  const EventCard({
    Key? key,
    required this.event,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final backgroundColor = EventViewModel().getCategoryColor(event.category);

    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Container(
        width: 180, // Fixed width for each card
        height: 200, // Fixed height for each card
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                event.title,
                style: const TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8.0),
              Row(
                children: [
                  const Icon(Icons.location_on,
                      color: Colors.white, size: 16.0),
                  const SizedBox(width: 4.0),
                  Text(
                    event.location,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14.0,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4.0),
              Row(
                children: [
                  const Icon(Icons.access_time,
                      color: Colors.white, size: 16.0),
                  const SizedBox(width: 4.0),
                  Text(
                    event.time,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14.0,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: backgroundColor,
                    backgroundColor: Colors.white, // Text color
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                  ),
                  onPressed: onPressed,
                  child: Text(
                    'Obtenir un billet',
                    style: TextStyle(color: backgroundColor),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
