import 'package:flutter/material.dart';
import 'package:sabeel/features/programme/emplois/views/emplois_tab.dart';
import 'package:sabeel/features/programme/event/view_models/event_view_model.dart';
import 'package:sabeel/features/programme/event/views/event_tab.dart';
import 'package:sabeel/features/programme/formation/views/formation_tab.dart';
import 'package:sabeel/widgets/search_bar.dart' as custom;

class ProgrammeScreen extends StatelessWidget {
  const ProgrammeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final eventViewModel = EventViewModel();

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: custom.SearchBar(),
            ),
            const TabBar(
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
            Expanded(
              child: TabBarView(
                children: [
                  const EmploisTab(),
                  EventsTab(events: eventViewModel.events),
                  const FormationsTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
