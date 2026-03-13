import 'package:flutter/material.dart';

final light = ThemeData(
  scaffoldBackgroundColor: Colors.white,

  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: Colors.yellow,
  ),
);

final dark = ThemeData(
  scaffoldBackgroundColor: Colors.black,

  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: Colors.white,
  ),
  textTheme: ThemeData.dark()        // ← نبدأ من الثيم الداكن الافتراضي
      .textTheme
      .apply(bodyColor: Colors.white, displayColor: Colors.white), // ← أي نص يبقى أبيض
);
