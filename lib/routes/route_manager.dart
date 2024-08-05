import 'package:flutter/material.dart';
import 'package:sabeel/features/auth/forgot_password_page.dart';
import 'package:sabeel/features/auth/sign_in_page.dart';
import 'package:sabeel/features/auth/sign_up_page.dart';
import 'package:sabeel/features/auth/verification_page.dart';
import 'package:sabeel/features/auth/success_page.dart';
import 'package:sabeel/features/auth/failure_page.dart';
import 'package:sabeel/features/home_page/views/home_view.dart';
import 'package:sabeel/features/onBoarding/views/onboarding_view.dart';
import 'package:sabeel/features/programme/event/views/succes_ticket.dart';
import 'package:sabeel/features/programme/programme_screen.dart';
import 'package:sabeel/pages/splash_screen.dart';

class RouteManager {
  static const String loadingPage = '/';
  static const String homePage = '/home';
  static const String onboard = '/onboard';
  static const String programme = '/programme';
  static const String succes = '/succes';
  static const String application = '/application';
  static const String signin = '/signin';
  static const String signup = '/signup';
  static const String forgetpass = '/forgetpass';
  static const String verification = '/verification';
  static const String success = '/success';
  static const String failure = '/failure';

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case loadingPage:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case homePage:
        return MaterialPageRoute(builder: (_) => const HomePage());
      case onboard:
        return MaterialPageRoute(builder: (_) => const OnBoarding());
      case programme:
        return MaterialPageRoute(builder: (_) => const ProgrammeScreen());
      case succes:
        return MaterialPageRoute(builder: (_) => const TicketSuccessPage());
      case signin:
        return MaterialPageRoute(builder: (_) => const SignInPage());
      case signup:
        return MaterialPageRoute(builder: (_) => const SignUpPage());
      case forgetpass:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordPage());
      case verification:
        return MaterialPageRoute(builder: (_) => const VerificationPage());
      case success:
        return MaterialPageRoute(builder: (_) => const SuccessPage());
      case failure:
        return MaterialPageRoute(builder: (_) => const FailurePage());
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Page not found'),
            ),
          ),
        );
    }
  }
}
