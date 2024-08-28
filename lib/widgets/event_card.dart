import 'package:flutter/material.dart';
import 'package:sabeel/features/programme/event/model/event_model.dart';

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
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Container(
        width: 180,
        height: 200,
        decoration: BoxDecoration(
          gradient: _getEventGradient(event.location),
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
                  const Icon(Icons.location_on, color: Colors.white, size: 16.0),
                  const SizedBox(width: 4.0),
                  Expanded(
                    child: Text(
                      event.location,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14.0,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4.0),
              Row(
                children: [
                  const Icon(Icons.access_time, color: Colors.white, size: 16.0),
                  const SizedBox(width: 4.0),
                  Expanded(
                    child: Text(
                      event.time,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14.0,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Center(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30.0),
                      ),
                    ),
                    onPressed: onPressed,
                    child: const Text(
                      'Obtenir un billet',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Gradient _getEventGradient(String category) {
    // Update this with actual logic to return gradient based on the category
    return const LinearGradient(
      colors: [Color(0xFF6C33DB), Color(0xFF9B63D9)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
  }
}
