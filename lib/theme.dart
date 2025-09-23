import 'package:flutter/material.dart';

final romanticTheme = ThemeData(
  primarySwatch: Colors.pink,
  scaffoldBackgroundColor: const Color(0xFFFDF0F5),
  appBarTheme: const AppBarTheme(
    color: Color(0xFFFFC0CB),
    iconTheme: IconThemeData(color: Colors.white),
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 22,
      fontWeight: FontWeight.bold,
      fontFamily: 'Cursive',
    ),
  ),
  textTheme: const TextTheme(
    bodyMedium: TextStyle(
      fontSize: 16,
      color: Colors.black87,
      fontFamily: 'Sans',
    ),
    headlineSmall: TextStyle(
      fontSize: 24,
      color: Colors.pinkAccent,
      fontFamily: 'Cursive',
    ),
  ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: Colors.white,
    selectedItemColor: Colors.pink,
    unselectedItemColor: Colors.grey,
    selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
  ),
);
