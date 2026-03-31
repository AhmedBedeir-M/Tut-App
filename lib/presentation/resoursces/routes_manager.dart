import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled/presentation/forgot_password/forgot_password_view.dart';
import 'package:untitled/presentation/login/login_view.dart';
import 'package:untitled/presentation/main/main_view.dart';
import 'package:untitled/presentation/onboarding/onboarding_view.dart';
import 'package:untitled/presentation/register/register_view.dart';
import 'package:untitled/presentation/resoursces/string_manager.dart';
import 'package:untitled/presentation/signup/signup.dart';
import 'package:untitled/presentation/splash/splash_view.dart';
import 'package:untitled/presentation/stored_details/stored_details_view.dart';

class Routes {
  static const String splashRoute = "/";
  static const String loginRoute = "/Login";
  static const String signUpRoute = "/Sign Up";
  static const String registerRoute = "/Register";
  static const String forgotPasswordRoute = "/ForgotPassword";
  static const String onBoardingRoute = "/onBoarding";
  static const String mainRoute = "/Main";
  static const String storeDetailsRoute = "/storeDetails";
}

class RoutesGenerator {
  static Route<dynamic> getRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.splashRoute:
        return MaterialPageRoute(builder: (_) => const SplashView());
      case Routes.splashRoute:
        return MaterialPageRoute(builder: (_) => const SignUpView());
      case Routes.onBoardingRoute:
        return MaterialPageRoute(builder: (_) => const OnboardingView());
      case Routes.loginRoute:
        return MaterialPageRoute(builder: (_) => const LoginView());
      case Routes.registerRoute:
        return MaterialPageRoute(builder: (_) => const RegisterView());
      case Routes.forgotPasswordRoute:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordView());
      case Routes.mainRoute:
        return MaterialPageRoute(builder: (_) => const MainView());
      case Routes.storeDetailsRoute:
        return MaterialPageRoute(builder: (_) => const StoredDetailsView());
      default:
        return unDefinedRoute();
    }
  }

  static Route<dynamic> unDefinedRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text(AppStrings.noRouteFound)),
        body: const Center(child: Text(AppStrings.noRouteFound)),
      ),
    );
  }
}
