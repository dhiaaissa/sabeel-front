import 'package:flutter/material.dart';
import 'package:sabeel/features/programme/formation/model/formation_model.dart';

class FormationDetailPage extends StatelessWidget {
  final FormationModel formation;

  const FormationDetailPage({super.key, required this.formation});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xff111928)),
        title: const Text(
          "Détails de la formation",
          style: TextStyle(color: Color(0xff111928)),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                formation.title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20.0,
                ),
              ),
              const SizedBox(height: 8.0),
              Text(
                formation.subtitle,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16.0,
                  color: Color(0xff667085),
                ),
              ),
              const SizedBox(height: 16.0),
              const Divider(color: Color(0xff667085)),
              const Text(
                'Ce que vous apprendrez',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16.0,
                ),
              ),
              const SizedBox(height: 8.0),
              ...formation.whatYouWillLearn.map((item) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Row(
                      children: [
                        const Icon(Icons.check, color: Color(0xFF6C33DB)),
                        const SizedBox(width: 8.0),
                        Expanded(
                          child: Text(
                            item,
                            style: const TextStyle(fontSize: 16.0),
                          ),
                        ),
                      ],
                    ),
                  )),
              const SizedBox(height: 16.0),
              const Divider(color: Color(0xff667085)),
              const Text(
                'Contenu du cours',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16.0,
                ),
              ),
              const SizedBox(height: 8.0),
              ...formation.courseContent.map((section) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Text(
                      section,
                      style: const TextStyle(fontSize: 16.0, color: Color(0xff667085)),
                    ),
                  )),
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
                formation.description,
                style: const TextStyle(fontSize: 16.0, color: Color(0xff667085)),
              ),
              const SizedBox(height: 24.0),
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C33DB),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                    padding: const EdgeInsets.symmetric(
                      vertical: 16.0,
                      horizontal: 24.0,
                    ),
                  ),
                  onPressed: () {
                    // Handle button press
                  },
                  child: const Text(
                    'Rejoindre',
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
      ),
    );
  }
}
