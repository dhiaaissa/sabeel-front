import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/features/programme/formation/view_model/training_view_model.dart';
import 'package:sabeel/features/programme/formation/views/training_detail_page.dart';
import 'package:sabeel/widgets/formation_card.dart';
import 'package:sabeel/widgets/search_bar.dart' as custom;

class FormationsTab extends StatelessWidget {
  const FormationsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: custom.SearchBar(),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Consumer<TrainingProvider>(
              builder: (context, provider, child) {
                if (provider.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (provider.errorMessage != null) {
                  return Center(child: Text(provider.errorMessage!));
                } else if (provider.trainings.isEmpty) {
                  return const Center(child: Text('No trainings available.'));
                } else {
                  return GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16.0,
                      mainAxisSpacing: 16.0,
                      childAspectRatio: 0.9,
                    ),
                    itemCount: provider.trainings.length,
                    itemBuilder: (context, index) {
                      return FormationCard(
                        formation: provider.trainings[index],
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => FormationDetailPage(formation: provider.trainings[index]),
                            ),
                          );
                        },
                      );
                    },
                  );
                }
              },
            ),
          ),
        ),
      ],
    );
  }
}
