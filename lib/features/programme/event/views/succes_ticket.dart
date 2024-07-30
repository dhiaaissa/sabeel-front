import 'package:flutter/material.dart';

class TicketSuccessPage extends StatelessWidget {
  const TicketSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(''),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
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
              child: Text('Paiement réussi', style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 24.0),
            Card(
              elevation: 2.0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Jeu de charité', style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4.0),
                    const Text('10 Juin 2022  •  7:00 - 12:00 PM'),
                    const SizedBox(height: 8.0),
                    const Text('x1 Billet adulte'),
                    const Text('B 14'),
                    const SizedBox(height: 8.0),
                    const Text('Votre paiement a réussi !!', style: TextStyle(color: Colors.green)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16.0),
            ElevatedButton(
              onPressed: () {
            Navigator.pushReplacementNamed(context,"/home" );              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.0)),
                padding: const EdgeInsets.symmetric(vertical: 16.0),
              ),
              child: const Text('Retour à l\'accueil', style: TextStyle(color: Colors.white, fontSize: 16.0)),
            ),
          ],
        ),
      ),
    );
  }
}
