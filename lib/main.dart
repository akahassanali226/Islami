import 'package:flutter/material.dart';
import 'package:islami/core/utils/route_manager.dart';
import 'package:islami/presentation/home/view/home_view.dart';

void main() {
  runApp(const IslamiApp());
}

class IslamiApp extends StatelessWidget {
  const IslamiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: RouteManager.homeRoute,
      routes: {RouteManager.homeRoute: (_) => HomeView()},
    );
  }
}
