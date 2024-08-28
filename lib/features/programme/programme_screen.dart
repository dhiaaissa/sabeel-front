import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/features/auth/view_models/user_view_model.dart';
import 'package:sabeel/features/programme/emplois/view_model/job_view_model.dart';
import 'package:sabeel/features/programme/emplois/views/emplois_tab.dart';
import 'package:sabeel/features/programme/event/view_models/event_view_model.dart';
import 'package:sabeel/features/programme/event/views/event_tab.dart';
import 'package:sabeel/features/programme/formation/view_model/training_view_model.dart';
import 'package:sabeel/features/programme/formation/views/training_tab.dart';


class ProgrammeScreen extends StatelessWidget {
  const ProgrammeScreen({super.key});

  @override
  Widget build(BuildContext context) {
  
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final authToken = authProvider.token; // Assuming token is stored here

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => JobProvider()..fetchJobOffers()),
        ChangeNotifierProvider(
          create: (_) => TrainingProvider()..fetchTrainings(authToken: authToken), // Pass authToken here
        ),
         ChangeNotifierProvider(
          create: (_) => EventProvider()..fetchEvents(authToken: authToken), // Pass authToken here
        ),
      ],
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
                    const EmploisTab(),
                    const EventsTab(),
                    const FormationsTab(), // No longer requires trainings parameter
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
