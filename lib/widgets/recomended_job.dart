import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/features/auth/view_models/user_view_model.dart';
import 'package:sabeel/features/programme/emplois/model/job_offer_model.dart';
import 'package:sabeel/features/programme/emplois/view_model/job_view_model.dart';
import 'package:sabeel/features/programme/emplois/views/emploi_detail_page.dart';
import 'package:sabeel/widgets/job_card.dart';

class RecommendedJobOffersCard extends StatefulWidget {
  const RecommendedJobOffersCard({Key? key}) : super(key: key);

  @override
  _RecommendedJobOffersCardState createState() => _RecommendedJobOffersCardState();
}

class _RecommendedJobOffersCardState extends State<RecommendedJobOffersCard> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final jobProvider = Provider.of<JobProvider>(context, listen: false);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (authProvider.token.isNotEmpty) {
        jobProvider.fetchRecommendedJobs(authProvider);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<JobProvider>(
      builder: (context, jobProvider, child) {
        if (jobProvider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (jobProvider.errorMessage != null) {
          return Center(child: Text(jobProvider.errorMessage!));
        }

        List<JobOffer> jobOffers = jobProvider.recommendedJobs;

        if (jobOffers.isEmpty) {
          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: const Center(child: Text("No recommended job offers available.")),
            ),
          );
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
                        // Handle 'Voir tout' tap if needed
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
                SizedBox(
                  height: 200.0, // Adjust height as needed
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: jobOffers.length,
                    itemBuilder: (context, index) {
                      final jobOffer = jobOffers[index];
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: EmploiCard(
                          jobOffer: jobOffer,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => JobOfferDetailPage(jobOffer: jobOffer),
                              ),
                            );
                          },
                        ),
                      );
                    },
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
