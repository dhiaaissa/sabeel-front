import 'package:flutter/material.dart';

class TicketSuccessPage extends StatelessWidget {
  final String eventTitle;
  final String location;
  final String date;
  final String time;
  final String section;
  final String seat;
  final String cost;
  final String ticketNumber;

  const TicketSuccessPage({
    Key? key,
    required this.eventTitle,
    required this.location,
    required this.date,
    required this.time,
    required this.section,
    required this.seat,
    required this.cost,
    required this.ticketNumber,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paiement Réussi'),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Color(0xff111928)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 50.0),
            const Center(
              child: Icon(Icons.check_circle, size: 100.0, color: Colors.green),
            ),
            const SizedBox(height: 16.0),
            const Center(
              child: Text(
                'Paiement réussi',
                style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 24.0),
            Card(
              elevation: 2.0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      eventTitle,
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4.0),
                    Text('$date  •  $time'),
                    const SizedBox(height: 8.0),
                    Text('x1 Billet adulte'),
                    Text('Section: $section, Siège: $seat'),
                    const SizedBox(height: 8.0),
                    Text('Coût: $cost', style: const TextStyle(color: Colors.green)),
                    const SizedBox(height: 8.0),
                    Text('Numéro du billet: $ticketNumber'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16.0),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, "/home");
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30.0),
                ),
                padding: const EdgeInsets.symmetric(vertical: 16.0),
              ),
              child: const Text(
                'Retour à l\'accueil',
                style: TextStyle(color: Colors.white, fontSize: 16.0),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
