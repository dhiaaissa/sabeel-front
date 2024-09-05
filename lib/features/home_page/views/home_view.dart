import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/features/auth/view_models/user_view_model.dart';
import 'package:sabeel/features/mission/views/mission_page.dart';
import 'package:sabeel/features/programme/programme_screen.dart';
import 'package:sabeel/features/settings/views/settings_page.dart';

import 'package:sabeel/widgets/bottom_nav_bar.dart';
import 'package:sabeel/widgets/daily_checkin_card.dart';
import 'package:sabeel/widgets/missions_card.dart';
import 'package:sabeel/widgets/recomended_job.dart';
import 'package:sabeel/widgets/recommended_events_card.dart';
import 'package:sabeel/widgets/trainings_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomeContent(),
    const ProgrammeScreen(),
    MissionPage(),
    const SettingsPage(),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      authProvider.loadToken(); // Load token and user ID from shared preferences and trigger loadCurrentUser
    });
  }

  void _onBottomNavTap(int index) {
    if (index >= 0 && index < _pages.length) {
      setState(() {
        _currentIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return WillPopScope(
      onWillPop: () async {
        if (_currentIndex == 0) {
          // If on the home page, do nothing or exit the app
          return false; // Prevent navigating back
        } else {
          // Otherwise, navigate to the home tab
          setState(() {
            _currentIndex = 0;
          });
          return false; // Prevent navigating back to sign-in
        }
      },
      child: Scaffold(
        appBar: _currentIndex == 0 || _currentIndex == 1 || _currentIndex == 2 || _currentIndex == 3
            ? AppBar(
                automaticallyImplyLeading: false, // Remove the back button
                title: Text(
                  _currentIndex == 0
                      ? 'Bonjour, ${authProvider.userName}'
                      : _currentIndex == 1
                          ? 'Programme'
                          : _currentIndex == 2
                              ? 'Mission'
                              : 'Parametre',
                ),
                backgroundColor: const Color(0xFF6E63A9),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(20.0),
                  ),
                ),
              )
            : null,
        body: _pages[_currentIndex],
        bottomNavigationBar: BottomNavBar(
          currentIndex: _currentIndex,
          onTap: _onBottomNavTap,
        ),
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.0)),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const DailyCheckInCard(),
              const SizedBox(height: 16.0),
              const RecommendedTrainingsCard(),
              const SizedBox(height: 16.0),
              const RecommendedEventsCard(),
              const SizedBox(height: 16.0),
              const RecommendedJobOffersCard(),
              const SizedBox(height: 16.0),
              const MissionsCard(),
            ],
          ),
        ),
      ),
    );
  }
}
