import 'package:flutter/material.dart';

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
              onPressed: () {
                Navigator.pushReplacementNamed(context,"/succes" );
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
