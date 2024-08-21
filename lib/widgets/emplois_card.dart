import 'package:flutter/material.dart';
import 'package:sabeel/features/programme/emplois/model/job_offer_model.dart';

class EmploiCard extends StatelessWidget {
  final JobOffer jobOffer;

  const EmploiCard({super.key, required this.jobOffer});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(12.0), // Adjust padding slightly to reduce overflow risk
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              jobOffer.title ?? 'No title available',
              style: const TextStyle(
                fontSize: 15.0, // Slightly reduced font size
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              'Source: ${jobOffer.source}',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13.0, // Slightly reduced font size
                color: Color(0xff667085),
              ),
            ),
             const SizedBox(height: 8.0),
            Text(
              'Nombre de postes: ${jobOffer.nbPosts ?? 'N/A'}',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14.0, // Slightly reduced font size
                color: Color(0xff667085),
              ),
            ),
            const SizedBox(height: 8.0),
            Expanded( // Using Expanded instead of Spacer
              child: Align(
                alignment: Alignment.bottomCenter,
                child: OutlinedButton(
                  onPressed: () {
                    if (jobOffer.sendResumeLink != null) {
                      // Handle resume submission link
                    }
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFF6C33DB)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                  ),
                  child: const Text(
                    'Postuler',
                    style: TextStyle(color: Color(0xFF6C33DB)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
