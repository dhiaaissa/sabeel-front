import 'package:flutter/material.dart';
import 'package:sabeel/features/programme/emplois/model/emploi_model.dart';
import 'package:sabeel/widgets/emplois_card.dart';
import 'package:sabeel/widgets/search_bar.dart' as custom;
import 'emploi_detail_page.dart'; // Make sure to import the detail page

class EmploisTab extends StatelessWidget {
  final List<EmploiModel> emplois;

  const EmploisTab({super.key, required this.emplois});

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
            padding: const EdgeInsets.all(8.0),
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16.0,
                mainAxisSpacing: 16.0,
                childAspectRatio: 0.9,
              ),
              itemCount: emplois.length,
              itemBuilder: (context, index) {
                final emploi = emplois[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EmploiDetailPage(emploi: emploi),
                      ),
                    );
                  },
                  child: EmploiCard(emploi: emploi),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
