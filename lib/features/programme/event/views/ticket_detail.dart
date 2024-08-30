import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:sabeel/features/programme/event/view_models/ticket_view_model.dart';
import 'package:sabeel/features/auth/view_models/user_view_model.dart';

class TicketDetailPage extends StatelessWidget {
  final String eventTitle;
  final String location;
  final String date;
  final String time;
  final String section;
  final String seat;
  final String cost;
  final String qrCode; // Path to QR code image
  final String ticketNumber;
  final String eventId; // Ensure eventId is passed correctly

  const TicketDetailPage({
    Key? key,
    required this.eventTitle,
    required this.location,
    required this.date,
    required this.time,
    required this.section,
    required this.seat,
    required this.cost,
    required this.qrCode,
    required this.ticketNumber,
    required this.eventId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xff111928)),
        title: const Text(
          "Billet",
          style: TextStyle(color: Color(0xff111928)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 2.0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Column(
                        children: [
                          Text(
                            eventTitle,
                            style: const TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4.0),
                          const Text('Présentez votre billet à l\'entrée', style: TextStyle(color: Color(0xff667085))),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16.0),
                    buildDetailRow('Emplacement', location),
                    buildDetailRow('Date', date),
                    buildDetailRow('Temps', time),
                    buildDetailRow('Section', section),
                    buildDetailRow('Siège', seat),
                    buildDetailRow('Coût', cost),
                    const SizedBox(height: 16.0),
                    Center(
                      child: Column(
                        children: [
                          Image.asset(qrCode, width: 100, height: 100),
                          const SizedBox(height: 8.0),
                          Text(ticketNumber, style: const TextStyle(fontSize: 16.0)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16.0),
            ElevatedButton(
              onPressed: () async {
                final ticketProvider = Provider.of<TicketProvider>(context, listen: false);
                final authProvider = Provider.of<AuthProvider>(context, listen: false);

                final userId = authProvider.userId;
                final authToken = authProvider.token;

                if (authToken.isNotEmpty && userId.isNotEmpty) {
                  await ticketProvider.purchaseTicket(
                    userId: userId,
                    eventId: eventId,
                    cost: cost,
                    section: section,
                    seat: seat,
                    authToken: authToken,
                  );

                  if (ticketProvider.paymentUrl != null) {
                    final String extractedUrl = ticketProvider.paymentUrl!.split(' ').last;
                    final Uri paymentUri = Uri.parse(extractedUrl);

                    if (await canLaunchUrl(paymentUri)) {
                      await launchUrl(paymentUri, mode: LaunchMode.externalApplication);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Could not launch payment URL")),
                      );
                    }
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(ticketProvider.errorMessage ?? "An error occurred")),
                    );
                  }
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Authentication token or user ID is missing.")),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.0)),
                padding: const EdgeInsets.symmetric(vertical: 16.0),
              ),
              child: const Text('Obtenir billet', style: TextStyle(color: Colors.white, fontSize: 16.0)),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildDetailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 1,
            child: Text(title, style: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 8.0),
          Expanded(
            flex: 2,
            child: Text(value, style: const TextStyle(fontSize: 16.0), overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
    );
  }
}
