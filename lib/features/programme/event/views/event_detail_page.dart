import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/features/programme/event/model/event_model.dart';
import 'package:sabeel/features/programme/event/view_models/ticket_view_model.dart';
import 'package:sabeel/features/auth/view_models/user_view_model.dart';
import 'package:sabeel/features/programme/event/views/ticket_detail.dart';

class EventDetailPage extends StatelessWidget {
  final EventModel event;

  const EventDetailPage({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xff111928)),
        title: const Text(
          "Détails de l'évènement",
          style: TextStyle(color: Color(0xff111928)),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              'assets/logoapp.png', // Replace with your event image asset
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Divider(color: Color(0xff667085)),
                  const Text(
                    "Titre de l'évènement",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16.0,
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    event.title,
                    style: const TextStyle(
                      fontSize: 18.0,
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  const Divider(color: Color(0xff667085)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Date',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16.0,
                            ),
                          ),
                          const SizedBox(height: 8.0),
                          Text(
                            event.date.toLocal().toString().split(' ')[0], // Use event date here
                            style: const TextStyle(
                              fontSize: 16.0,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Temps',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16.0,
                            ),
                          ),
                          const SizedBox(height: 8.0),
                          Text(
                            event.time,
                            style: const TextStyle(
                              fontSize: 16.0,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16.0),
                  const Divider(color: Color(0xff667085)),
                  const Text(
                    'Description',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16.0,
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    event.description,
                    style: const TextStyle(
                      fontSize: 16.0,
                    ),
                  ),
                  const SizedBox(height: 24.0),
                  Center(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 12.0,
                          horizontal: 24.0,
                        ),
                      ),
                      onPressed: () async {
                        final ticketProvider = Provider.of<TicketProvider>(context, listen: false);
                        final authProvider = Provider.of<AuthProvider>(context, listen: false); // Get the AuthProvider

                        final userId = authProvider.userId;
                        final authToken = authProvider.token;
                        final String eventId = event.id;
                        final cost = "100.0"; // Numeric string without currency symbols

                        if (authToken.isNotEmpty && userId.isNotEmpty) {
                          await ticketProvider.purchaseTicket(
                            userId: userId,
                            eventId: eventId,
                            cost: cost,
                            section: '204',
                            seat: 'B 14',
                            authToken: authToken,
                          );

                          if (ticketProvider.errorMessage == null) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => TicketDetailPage(
                                  eventTitle: event.title,
                                  location: event.location,
                                  eventId: eventId ,
                                  date: event.date.toLocal().toString().split(' ')[0],
                                  time: event.time,
                                  section: '204',
                                  seat: 'B 14',
                                  cost: cost , // Use the string cost
                                  qrCode: 'assets/logoapp.png',
                                  ticketNumber: '12345678', // Replace with the actual ticket number
                                ),
                              ),
                            );
                          } else {
                            // Handle error
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(ticketProvider.errorMessage!)),
                            );
                          }
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Authentication token or user ID is missing.")),
                          );
                        }
                      },
                      child: const Text(
                        'Obtenir un billet',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16.0,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
