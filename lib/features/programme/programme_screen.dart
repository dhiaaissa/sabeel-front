import 'package:flutter/material.dart';
import 'package:sabeel/features/programme/emplois/view_model/emploi_view_model.dart';
import 'package:sabeel/features/programme/emplois/views/emplois_tab.dart';
import 'package:sabeel/features/programme/event/view_models/event_view_model.dart';
import 'package:sabeel/features/programme/event/views/event_tab.dart';
import 'package:sabeel/features/programme/formation/view_model/formation_view_model.dart';
import 'package:sabeel/features/programme/formation/views/formation_tab.dart';

class ProgrammeScreen extends StatelessWidget {
  const ProgrammeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final eventViewModel = EventViewModel();
    final emploiViewModel = EmploiViewModel();
    final formationViewModel = FormationViewModel();

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0), 
              child: const TabBar(
                indicatorColor: Colors.purple,
                indicatorWeight: 3.0,
                labelColor: Colors.purple,
                unselectedLabelColor: Colors.grey,
                labelStyle: TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                ),
                unselectedLabelStyle: TextStyle(
                  fontSize: 14.0,
                  fontWeight: FontWeight.normal,
                ),
                tabs: [
                  Tab(text: 'Emplois'),
                  Tab(text: 'Événements'),
                  Tab(text: 'Formations'),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  EmploisTab(emplois: emploiViewModel.emplois),
                  EventsTab(events: eventViewModel.events),
                  FormationsTab(formations: formationViewModel.formations),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
