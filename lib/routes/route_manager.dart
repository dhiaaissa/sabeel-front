import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/features/auth/view_models/user_view_model.dart';
import 'package:sabeel/features/auth/views/activate_acount.dart';
import 'package:sabeel/features/auth/views/failure_page.dart';
import 'package:sabeel/features/auth/views/forgot_password_page.dart';
import 'package:sabeel/features/auth/views/sign_in_page.dart';
import 'package:sabeel/features/auth/views/sign_up_page.dart';
import 'package:sabeel/features/auth/views/success_page.dart';
import 'package:sabeel/features/auth/views/verification_page.dart';
import 'package:sabeel/features/home_page/views/home_view.dart';
import 'package:sabeel/features/onBoarding/views/onboarding_view.dart';
import 'package:sabeel/features/programme/event/views/succes_ticket.dart';
import 'package:sabeel/features/programme/programme_screen.dart';
import 'package:sabeel/features/settings/views/contact_page.dart';
import 'package:sabeel/features/settings/views/faq_page.dart';
import 'package:sabeel/features/settings/views/help_page.dart';
import 'package:sabeel/features/settings/views/language_page.dart';
import 'package:sabeel/features/settings/views/notifications_page.dart';
import 'package:sabeel/features/settings/views/points_page.dart';
import 'package:sabeel/features/settings/views/profile_page.dart';
import 'package:sabeel/features/settings/views/settings_page.dart';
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
  static const String activateaccount = '/activateaccount';
  static const String forgetpass = '/forgetpass';
  static const String changepass = '/changepass';
  static const String resetpass = '/resetpass';
  static const String verification = '/verification';
  static const String success = '/success';
  static const String failure = '/failure';
  static const String setting = '/settings';
  static const String profile = '/profile';
  static const String points = '/points';
  static const String notifications = '/notifications';
  static const String language = '/language';
  static const String contact = '/contact';
  static const String faq = '/faq';
  static const String help = '/help';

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
        return MaterialPageRoute(builder: (_) => ChangeNotifierProvider(
            create: (_) => AuthProvider(),  // Provide AuthProvider for SignUpPage
            child: const SignInPage(),
        )
        );

      case signup:
        return MaterialPageRoute(
          builder: (_) => ChangeNotifierProvider(
            create: (_) => AuthProvider(),  // Provide AuthProvider for SignUpPage
            child: const SignUpPage(),
          ),
        );
        case activateaccount:
        return MaterialPageRoute(builder: (_) => const ActivateAccountPage());
      case forgetpass:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordPage());
             case changepass:
        
         
      case verification:
        return MaterialPageRoute(builder: (_) => const VerificationPage());
      case success:
        return MaterialPageRoute(builder: (_) => const SuccessPage());
      case failure:
        return MaterialPageRoute(builder: (_) => const FailurePage());
      case setting:
        return MaterialPageRoute(builder: (_) => const SettingsPage());
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfilePage());
      case points:
        return MaterialPageRoute(builder: (_) => const PointsPage());
      case notifications:
        return MaterialPageRoute(builder: (_) => const NotificationsPage());
      case language:
        return MaterialPageRoute(builder: (_) => const LanguagePage());
      case contact:
        return MaterialPageRoute(builder: (_) => const ContactPage());
      case faq:
        return MaterialPageRoute(builder: (_) => const FAQPage());
      case help:
        return MaterialPageRoute(builder: (_) => const HelpPage());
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
