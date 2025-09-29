import 'package:flutter/material.dart';

import '../../core/resources/colors_manager.dart';

class ThemeManager{
  static final ThemeData light = ThemeData(
    appBarTheme: AppBarTheme(
      backgroundColor: ColorsManager.black,
      foregroundColor: ColorsManager.gold,
      titleTextStyle: TextStyle(fontSize: 22,fontWeight: FontWeight.bold,color: ColorsManager.gold),
    ),
      scaffoldBackgroundColor: ColorsManager.black,
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        unselectedItemColor: ColorsManager.black,
        selectedItemColor: ColorsManager.white,
        backgroundColor: ColorsManager.gold,
        type: BottomNavigationBarType.fixed,
      )
  );
  static final ThemeData dark = ThemeData(
      appBarTheme: AppBarTheme(
        backgroundColor: ColorsManager.black,
        foregroundColor: ColorsManager.gold,
        titleTextStyle: TextStyle(fontSize: 22,fontWeight: FontWeight.bold,color: ColorsManager.gold),
      ),
      scaffoldBackgroundColor: ColorsManager.black,
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        unselectedItemColor: ColorsManager.white,
        selectedItemColor: ColorsManager.black,
        backgroundColor: ColorsManager.gold,
        type: BottomNavigationBarType.fixed,
      )
  );

}