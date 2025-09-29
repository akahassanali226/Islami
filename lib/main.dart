import 'package:flutter/material.dart';
import 'package:islami/core/utils/color_manager.dart';
import 'package:islami/core/utils/route_manager.dart';
import 'package:islami/core/utils/style_manager.dart';
import 'package:islami/presentation/home/view/home_view.dart';
import 'package:islami/presentation/onboarding/view/onboarding_view.dart';

void main() {
  runApp(const IslamiApp());
}

class IslamiApp extends StatelessWidget {
  const IslamiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        navigationBarTheme: NavigationBarThemeData(
          labelTextStyle: WidgetStateProperty.all(StyleManager.tabsLabelStyle),
          backgroundColor: ColorManager.goldColor,
          indicatorColor: ColorManager.blackColor.withValues(alpha: 0.6),
        ),
      ),
      initialRoute: RouteManager.onboardingRoute,
      routes: {
        RouteManager.homeRoute: (_) => HomeView(),
        RouteManager.onboardingRoute: (_) => OnboardingView(),
      },
    );
  }
}
