import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/features/programme/emplois/view_model/job_view_model.dart';
import 'package:sabeel/features/programme/event/view_models/event_view_model.dart';
import 'package:sabeel/features/programme/event/view_models/ticket_view_model.dart';
import 'package:sabeel/features/programme/formation/view_model/training_view_model.dart';
import 'package:sabeel/routes/route_manager.dart';
import 'package:sabeel/features/auth/view_models/user_view_model.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()..loadToken()), 
        ChangeNotifierProvider(create: (_) => JobProvider()),
        ChangeNotifierProvider(create: (_) => TrainingProvider()),
        ChangeNotifierProvider(create: (_) => EventProvider()),
        ChangeNotifierProvider(create: (_) => TicketProvider())
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvoked: (bool shouldPop) => _onWillPop(shouldPop),
      child: MaterialApp(
        navigatorKey: MyApp.navigatorKey,
        debugShowCheckedModeBanner: false,
        onGenerateRoute: RouteManager.onGenerateRoute,
        initialRoute: RouteManager.loadingPage,
        theme: mainTheme,
      ),
    );
  }

  void _onWillPop(bool shouldPop) {
    final currentState = MyApp.navigatorKey.currentState;
    final currentRoute = currentState?.overlay?.context != null
        ? ModalRoute.of(currentState!.overlay!.context)?.settings.name
        : null;

    if (currentRoute == RouteManager.signin || currentRoute == RouteManager.loadingPage) {
      // Prevent back navigation on the sign-in page and loading page
      return;
    }

    // Allow back navigation if there's a previous route to pop
    if (currentState?.canPop() ?? false) {
      currentState?.pop();
    }
  }
}
