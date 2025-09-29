import 'package:flutter/material.dart';
import 'package:islami_app/config/theme/theme_manager.dart';
import 'package:islami_app/core/routes_manager/routes_manager.dart';

import 'core/resources/colors_manager.dart';

void main() {
  runApp(IslamiApp());
}

class IslamiApp extends StatelessWidget {
  const IslamiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      darkTheme: ThemeManager.dark,
      theme: ThemeManager.light,
      themeMode: ThemeMode.light,
      debugShowCheckedModeBanner: false,
      routes: RoutesManager.routes,
      initialRoute: RoutesManager.splash,
    );
  }
}