import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/features/programme/emplois/view_model/job_view_model.dart';
import 'package:sabeel/widgets/emplois_card.dart';
import 'emploi_detail_page.dart';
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
              return Column(
                children: [
                  Expanded(
                    child: Padding(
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
                            child: EmploiCard(jobOffer: jobOffer),
                          );
                        },
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: jobProvider.currentPage > 0
                              ? jobProvider.previousPage
                              : null,
                          icon: const Icon(Icons.arrow_back),
                        ),
                        Text(
                          '${jobProvider.currentPage + 1} / ${jobProvider.totalPages}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        IconButton(
                          onPressed: jobProvider.currentPage < jobProvider.totalPages - 1
                              ? jobProvider.nextPage
                              : null,
                          icon: const Icon(Icons.arrow_forward),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
