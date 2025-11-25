import 'package:flutter/material.dart';
import 'package:start/core/managers/string_manager.dart';
import 'package:start/core/ui/profile_item.dart';
import 'package:start/features/Auth/view/Screens/LoginPage.dart';
import 'package:start/features/Auth/view/Screens/OTPpage.dart';
import 'package:start/features/Auth/view/Screens/SignupPage.dart';
import 'package:start/features/ComplaintForm/view/Screens/ComplaintFormPage.dart';
import 'package:start/features/HomePage/view/Screens/HomePage.dart';
import 'package:start/features/MyCompliants/view/Screens/MyCompliantsPage.dart';

class AppRouter {
  Route? onGenerateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case LoginPage.routeName:
        return MaterialPageRoute(builder: (context) => LoginPage());
      case SignUpPage.routeName:
        return MaterialPageRoute(builder: (context) => SignUpPage());
      case OtpVerificationPage.routeName:
        return MaterialPageRoute(builder: (context) => OtpVerificationPage());
      case HomePage.routeName:
        return MaterialPageRoute(builder: (context) => HomePage());
      case ComplaintFormPage.routeName:
        return MaterialPageRoute(builder: (context) => ComplaintFormPage());
      case MyComplaintsPage.routeName:
        return MaterialPageRoute(builder: (context) => MyComplaintsPage());

      default:
        return unDefinedRoute();
    }
  }

  Route<dynamic> unDefinedRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(
          title: const Text(AppStrings.noRouteFound),
        ),
        body: const Center(
          child: Text(AppStrings.noRouteFound),
        ),
      ),
    );
  }
}
