import 'package:flutter/cupertino.dart';
import 'package:islami/features/main_layout/main_layout.dart';
import 'package:islami/features/on_boarding/on_boarding_details.dart';
import 'package:islami/features/splash/splash.dart';
import 'package:islami/features/sura_details/sura_details_screen.dart';

class RoutesManager {
  static const String splash = "/splash";
  static const String onBoarding = "/onBoarding";
  static const String mainLayout = "/mainLayout";
  static const String suraDetails = "/suraDetails";

  static Map<String, WidgetBuilder> routes = {
    splash: (context) => Splash(),
    mainLayout: (context) => MainLayout(),
    suraDetails: (context) => SuraDetailsScreen(),
    onBoarding: (context) => OnBoardingDetails(),
  };
}
