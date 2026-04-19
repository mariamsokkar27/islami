import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/config/theme/theme_manager.dart';
import 'package:islami/core/routes_manager/routes_manager.dart';

void main() {
  runApp(IslamiApp());
}

class IslamiApp extends StatelessWidget {
  const IslamiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,

        routes: RoutesManager.routes,
        initialRoute: RoutesManager.splash,
        theme: ThemeManager.light,
        darkTheme: ThemeManager.dark,

        themeMode: ThemeMode.light,
      ),
    );
  }
}
