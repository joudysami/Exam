import 'package:exam_app/routes/app_route_names.dart';
import 'package:exam_app/screens/exams/exam_screen.dart';
import 'package:exam_app/screens/exams/home_screen.dart';
import 'package:exam_app/screens/exams/profile_screen.dart';
import 'package:exam_app/screens/exams/login_screen.dart';
import 'package:exam_app/screens/exams/onboarding_1_screen.dart';
import 'package:exam_app/screens/exams/question_screen.dart';
import 'package:exam_app/screens/exams/result_exam.dart';
import 'package:exam_app/screens/exams/splash_screen.dart';
import 'package:flutter/material.dart';

class AppRouter {
  static Route<dynamic>? onGenerateRoute(RouteSettings Settings) {
    switch (Settings.name) {
      case AppRouteNames.splash_screen:
        return MaterialPageRoute(
          builder: (context) {
            return SplashScreen();
          },
        );
      case AppRouteNames.onboarding_1_screen:
        return MaterialPageRoute(
          builder: (context) {
            return Onboarding1Screen();
          },
        );
      case AppRouteNames.login_screen:
        return MaterialPageRoute(
          builder: (context) {
            return LoginScreen();
          },
        );

      case AppRouteNames.exam_screen:
        return MaterialPageRoute(
          builder: (context) {
            return Exam();
          },
        );
      case AppRouteNames.profile_screen:
        return MaterialPageRoute(
          builder: (context) {
            return ProfileScreen();
          },
        );
      case AppRouteNames.home_screen:
        return MaterialPageRoute(
          builder: (context) {
            return HomeScreen();
          },
        );

      case AppRouteNames.question_screen:
        return MaterialPageRoute(
          builder: (context) {
            return QuestionScreen();
          },
        );

      case AppRouteNames.result_screen:
        return MaterialPageRoute(
          builder: (context) {
            return ResultExam();
          },
        );
      default:
        return MaterialPageRoute(
          builder: (context) {
            return Container();
          },
        );
    }
  }
}
