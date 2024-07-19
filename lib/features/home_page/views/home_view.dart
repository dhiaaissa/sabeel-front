import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sabeel/widgets/bottom_nav_bar.dart';
import 'package:sabeel/widgets/daily_checkin_card.dart';
import 'package:sabeel/widgets/job_offers_card.dart';
import 'package:sabeel/widgets/missions_card.dart';
import 'package:sabeel/widgets/events_card.dart';
import 'package:sabeel/widgets/trainings_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomePage> {
  int _currentIndex = 0;

  void _onBottomNavTap(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bonjour, Marissa Edward'),
        backgroundColor: Color(0xFF6E63A9),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20.0),
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.0)),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DailyCheckInCard(),
                SizedBox(height: 16.0),
                RecommendedTrainingsCard(),
                SizedBox(height: 16.0),
                RecommendedEventsCard(),
                SizedBox(height: 16.0),
                JobOffersCard(),
                SizedBox(height: 16.0),
                MissionsCard(),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onBottomNavTap,
      ),
    );
  }
}
