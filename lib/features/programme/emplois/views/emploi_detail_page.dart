import 'package:flutter/material.dart';
import 'package:sabeel/features/programme/emplois/model/job_offer_model.dart';
import 'package:sabeel/features/programme/emplois/views/aplication_page.dart';

class JobOfferDetailPage extends StatelessWidget {
  final JobOffer jobOffer;

  const JobOfferDetailPage({super.key, required this.jobOffer});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xff111928)),
        title: const Text(
          "Détails de l'offre d'emploi",
          style: TextStyle(color: Color(0xff111928)),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    Image.asset(
                      'assets/google.png', // Replace with your company logo asset
                      width: 80,
                      height: 80,
                    ),
                    const SizedBox(height: 8.0),
                    Text(
                      jobOffer.title ?? 'Titre indisponible',  // Handle null title
                      style: const TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4.0),
                    Text(
                      jobOffer.source ?? 'Source inconnue',
                      style: const TextStyle(
                        color: Color(0xff667085),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16.0),
              const Divider(color: Color(0xff667085)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildDetailItem('Salaire', jobOffer.postDate ?? 'N/A'), // Replace with actual salary field if available
                  _buildDetailItem('Type d\'emploi', jobOffer.place ?? 'N/A'), // Replace with job type if available
                  _buildDetailItem('nbplace', jobOffer.nbPosts ?? 'N/A'), // Replace with position if available
                ],
              ),
              const SizedBox(height: 16.0),
              const Text(
                'Description de l\'offre',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16.0,
                ),
              ),
              const SizedBox(height: 8.0),
              Text(
                jobOffer.description,
                style: const TextStyle(fontSize: 16.0, color: Color(0xff667085)),
              ),
              const SizedBox(height: 16.0),
              const Text(
                'Exigences',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16.0,
                ),
              ),
              const SizedBox(height: 8.0),
              // Replace this placeholder with the actual requirements list
              const Text('Voir les détails de l\'offre pour les exigences.', style: TextStyle(fontSize: 16.0, color: Color(0xff667085))),
              const SizedBox(height: 16.0),
              const Text(
                'Emplacement',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16.0,
                ),
              ),
              const SizedBox(height: 8.0),
              Text(
                jobOffer.place ?? 'Non spécifié',
                style: const TextStyle(fontSize: 16.0),
              ),
              const SizedBox(height: 16.0),
              Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.0),
                  image: const DecorationImage(
                    image: AssetImage('assets/map.png'), // Replace with actual map or image
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 16.0),
              const Text(
                'Informations',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16.0,
                ),
              ),
              const SizedBox(height: 8.0),
              _buildInfoItem('Qualification', jobOffer.title ?? 'Non spécifiée'), // Adjust to use correct field if available
              _buildInfoItem('Expérience', jobOffer.date ?? 'Non spécifiée'), // Adjust to use correct field
              _buildInfoItem('Spécialisation', jobOffer.title ?? 'Non spécifiée'), // Adjust to use correct field
              const SizedBox(height: 24.0),
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C33DB),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                    padding: const EdgeInsets.symmetric(
                      vertical: 12.0,
                      horizontal: 24.0,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ApplicationPage(jobOffer: jobOffer),
                      ),
                    );
                  },
                  child: const Text(
                    'Appliquer maintenant',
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

  Widget _buildDetailItem(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16.0,
            color: Color(0xff667085),
          ),
        ),
        const SizedBox(height: 8.0),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16.0,
            color: Color(0xFF6C33DB),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoItem(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16.0,
            ),
          ),
          const SizedBox(height: 4.0),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16.0,
            ),
          ),
        ],
      ),
    );
  }
}
