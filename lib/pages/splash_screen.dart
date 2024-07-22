import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sabeel/routes/route_manager.dart';
import 'package:sabeel/widgets/app_progress_indicator.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Timer(const Duration(seconds: 3), () {
      Navigator.popAndPushNamed(context, RouteManager.onboard);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image(
              image:
                  AssetImage('assets/logoapp.png'), // Update with the new image
              width: 170.0, // Adjust size as needed
              height: 170.0,
            ),
            SizedBox(height: 20), // Space between image and progress indicator
            AppProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
