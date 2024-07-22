import 'package:flutter/material.dart';
import 'package:sabeel/consts/styles.dart';
<<<<<<< HEAD
=======
import 'package:sabeel/routes/route_manager.dart';
>>>>>>> origin/home_feature

import 'features/home_page/views/home_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: MyApp.navigatorKey,
      debugShowCheckedModeBanner: false,
<<<<<<< HEAD
      theme:mainTheme,
=======
      onGenerateRoute: RouteManager.onGenerateRoute,
      initialRoute: RouteManager.loadingPage,
      theme: mainTheme,
>>>>>>> origin/home_feature
      home: const HomePage(),
    );
  }
}
