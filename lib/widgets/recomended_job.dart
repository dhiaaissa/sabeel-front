import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/features/programme/emplois/model/job_offer_model.dart';
import 'package:sabeel/features/programme/emplois/view_model/job_view_model.dart';
import 'package:sabeel/widgets/job_card.dart';

class RecommendedJobOffersCard extends StatelessWidget {
  const RecommendedJobOffersCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<JobProvider>(
      builder: (context, jobProvider, child) {
        // Debugging statement to verify if jobs are loaded
        print("Loading status: ${jobProvider.isLoading}, Jobs: ${jobProvider.jobOffers.length}");

        if (jobProvider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (jobProvider.errorMessage != null) {
          return Center(child: Text(jobProvider.errorMessage!));
        }

        List<JobOffer> jobOffers = jobProvider.jobOffers;

        if (jobOffers.isEmpty) {
          return const Center(child: Text("No recommended job offers available."));
        }

        return Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Offres d\'emploi recommandées',
                      style: TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        // Handle 'Voir tout' tap
                      },
                      child: const Text(
                        'Voir tout',
                        style: TextStyle(
                          color: Color(0xFF6C33DB),
                          fontSize: 16.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8.0),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: jobOffers.map((jobOffer) {
                      return EmploiCard(
                        jobOffer: jobOffer,
                        // Add navigation to job details or any specific action if needed
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
