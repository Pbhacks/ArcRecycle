import "package:flutter/material.dart";

final ThemeData goldTheme = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: Colors.black,
  fontFamily: "Montserrat",
  colorScheme: const ColorScheme.dark(
    primary: Color(0xFFD4AF37),
    secondary: Color(0xFFFFD700),
    background: Colors.black,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFFD4AF37),
      foregroundColor: Colors.black,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
  ),
  appBarTheme: const AppBarTheme(backgroundColor: Colors.transparent, elevation: 0),
  textTheme: const TextTheme(
    headlineLarge: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, letterSpacing: 0.5),
    bodyMedium: TextStyle(color: Colors.white70),
  ),
);

final ThemeData minimalTheme = ThemeData(
  brightness: Brightness.light,
  scaffoldBackgroundColor: Colors.white,
  fontFamily: "SF Pro Display",
  colorScheme: const ColorScheme.light(
    primary: Color(0xFFC62828),
    secondary: Colors.black87,
    background: Colors.white,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFFC62828),
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
  ),
  appBarTheme: const AppBarTheme(backgroundColor: Colors.transparent, elevation: 0, foregroundColor: Colors.black),
  textTheme: const TextTheme(
    headlineLarge: TextStyle(color: Colors.black, fontWeight: FontWeight.w700, letterSpacing: 0.3),
    bodyMedium: TextStyle(color: Colors.black87),
  ),
);
