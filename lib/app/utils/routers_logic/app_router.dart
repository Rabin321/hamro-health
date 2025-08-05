import 'package:flutter/material.dart';
import 'package:hamrohealth/app/utils/routers_logic/app_routes.dart';
import 'package:hamrohealth/app/widgets/customBottomNavBar.dart';
import 'package:hamrohealth/screens/calender.dart';
import 'package:hamrohealth/screens/chat.dart';
import 'package:hamrohealth/screens/child_data_chart_screen.dart';
import 'package:hamrohealth/screens/emergency_info_screen.dart';
import 'package:hamrohealth/screens/events.dart';
import 'package:hamrohealth/screens/homepage.dart';
import 'package:hamrohealth/screens/login_email_pass.dart';
import 'package:hamrohealth/screens/otpScreen.dart';
import 'package:hamrohealth/screens/profile.dart';
import 'package:hamrohealth/screens/signup.dart';

class AppRouter {
  AppRouter();

  PageRouteBuilder _transitionTo(Widget child) {
    return PageRouteBuilder(
        barrierColor: Colors.white,
        transitionDuration: const Duration(milliseconds: 300),
        reverseTransitionDuration: const Duration(milliseconds: 300),
        maintainState: false,
        pageBuilder: (context, animation, secondaryAnimation) {
          return child;
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: animation.drive(
              Tween(begin: const Offset(1, 0), end: const Offset(0, 0))
                  .chain(CurveTween(curve: Curves.easeOutSine)),
            ),
            child: child,
          );
        });
  }

  Route generateRoute(settings) {
    switch (settings.name) {
      case AppRoutes.signUp:
        return _transitionTo(const SignUp());
      case AppRoutes.login:
        return _transitionTo(const Login());
      case AppRoutes.otpScreen:
        final args = settings.arguments as Map<String, dynamic>?;

        if (args != null && args.containsKey('phoneNumber')) {
          return _transitionTo(OtpScreen(phoneNumber: args['phoneNumber']));
        } else {
          return _transitionTo(OtpScreen());
        }
      case AppRoutes.homePage:
        return _transitionTo(const HomePage());
      case AppRoutes.customBottomNavbar:
        return _transitionTo(const CustomBottomNavBar());
      case AppRoutes.chatScreen:
        return _transitionTo(const ChatScreen());
      case AppRoutes.calenderScreen:
        return _transitionTo(const CalenderScreen());
      case AppRoutes.profile:
        return _transitionTo(const Profile());
      case AppRoutes.events:
        return _transitionTo(const Events());
      case AppRoutes.emergencyInfoScreen:
        return _transitionTo(const EmergencyInfoPage());
      case AppRoutes.childDataChartPage:
        return _transitionTo(const ChildDataChartPage());
      default:
        return _transitionTo(const Login());
    }
  }
}
