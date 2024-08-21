import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/features/programme/emplois/view_model/emploi_view_model.dart';

import 'package:sabeel/widgets/emplois_card.dart';
import 'emploi_detail_page.dart';  // Ensure correct import for detail page
import 'package:sabeel/widgets/search_bar.dart' as custom;
class EmploisTab extends StatelessWidget {
  const EmploisTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(16.0),
           child: custom.SearchBar(),
        ),
        Expanded(
          child: Consumer<JobProvider>(
            builder: (context, jobProvider, child) {
              if (jobProvider.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (jobProvider.jobOffers.isEmpty) {
                return const Center(child: Text('No job offers found.'));
              }
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16.0,
                    mainAxisSpacing: 16.0,
                    childAspectRatio: 0.9,
                  ),
                  itemCount: jobProvider.jobOffers.length,
                  itemBuilder: (context, index) {
                    final jobOffer = jobProvider.jobOffers[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => JobOfferDetailPage(jobOffer: jobOffer),
                          ),
                        );
                      },
                      child: EmploiCard(jobOffer: jobOffer), // Passing jobOffer to EmploiCard
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
