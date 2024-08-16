import 'package:flutter/material.dart';
import 'package:sabeel/features/programme/emplois/model/emploi_model.dart';
import 'job_application_progress_page.dart';

class ApplicationPage extends StatelessWidget {
  final EmploiModel emploi;

  const ApplicationPage({super.key, required this.emploi});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xff111928)),
        title: const Text(
          "Appliquer maintenant",
          style: TextStyle(color: Color(0xff111928)),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Column(
                  children: [
                    Image.asset(
                      'assets/logoapp.png', // Replace with your company logo asset
                      width: 80,
                      height: 80,
                    ),
                    const SizedBox(height: 8.0),
                    Text(
                      emploi.title,
                      style: const TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4.0),
                    Text(
                      "${emploi.experience} - ${emploi.experience} - il y a ${emploi.experience}",
                      style: const TextStyle(
                        color: Color(0xff667085),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16.0),
              const Divider(color: Color(0xff667085)),
              const Text(
                "Télécharger un CV",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16.0,
                ),
              ),
              const SizedBox(height: 8.0),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => JobApplicationProgressPage(emploi: emploi),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: const Color(0xff667085),
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.file_upload, color: Colors.purple),
                      SizedBox(width: 8.0),
                      Text(
                        "Télécharger un CV",
                        style: TextStyle(color: Colors.purple, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8.0),
              const Text(
                "Fichiers PDF, Png ou Jpg, chacun jusqu'à 5 Mo",
                style: TextStyle(color: Color(0xff667085)),
              ),
              const SizedBox(height: 16.0),
              const Text(
                "Information",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16.0,
                ),
              ),
              const SizedBox(height: 8.0),
              TextFormField(
                maxLines: 5,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Explain why you are the right person for this job",
                ),
              ),
              const SizedBox(height: 16.0),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => JobApplicationProgressPage(emploi: emploi),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.0)),
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                ),
                child: const Text('Appliquer maintenant', style: TextStyle(color: Colors.white, fontSize: 16.0)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
