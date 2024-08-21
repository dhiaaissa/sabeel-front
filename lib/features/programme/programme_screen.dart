import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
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
    final formationViewModel = FormationViewModel();

    return ChangeNotifierProvider(
      create: (_) => JobProvider()..fetchJobOffers(),
      child: DefaultTabController(
        length: 3,
        child: Scaffold(
          body: Column(
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16.0),
                child: TabBar(
                  indicatorColor: Color(0xFF6C33DB),
                  indicatorWeight: 3.0,
                  labelColor: Color(0xFF6C33DB),
                  unselectedLabelColor: Color(0xff667085),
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
                    const EmploisTab(), // No need to pass `emplois`
                    EventsTab(events: eventViewModel.events),
                    FormationsTab(formations: formationViewModel.formations),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
