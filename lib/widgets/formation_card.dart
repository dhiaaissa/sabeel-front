import 'package:flutter/material.dart';
import 'package:sabeel/features/programme/formation/model/formation_model.dart';

class FormationCard extends StatelessWidget {
  final FormationModel formation;
  final VoidCallback onPressed;

  const FormationCard({super.key, required this.formation, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
              decoration: BoxDecoration(
                color: Colors.orange.shade100,
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Text(
                'Get ${formation.points} points',
                style: TextStyle(
                  color: Colors.orange.shade700,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              formation.title,
              style: const TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4.0),
            Text(
              formation.title,
              style: const TextStyle(
                fontSize: 14.0,
                color: Color(0xff667085),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const Spacer(),
            Center(
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF6C33DB)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                ),
                onPressed: onPressed,
                child: const Text(
                  'Postuler',
                  style: TextStyle(color: Color(0xFF6C33DB)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
