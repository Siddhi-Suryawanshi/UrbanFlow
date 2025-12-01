import 'package:flutter/material.dart';

class PrimaryTheme {
  final theme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: Colors.black,
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xff222222),
      onPrimary: Colors.white,
      secondary: Colors.amber,
      onSecondary: Colors.black,
      tertiary: Color(0xffA020F0),
      onTertiary: Colors.white,
      error: Color(0xff222222),
      onError: Color(0xff222222),
      surface: Color(0xff222222),
      onSurface: Color(0xff222222),
    ),
    textTheme: TextTheme(
      displayLarge: TextStyle(
        color: Colors.white,
        fontFamily: 'Quantico',
        fontWeight: FontWeight.bold,
        fontSize: 40,
      ),
      displayMedium: TextStyle(
        color: Colors.white,
        fontFamily: 'Quantico',
        fontWeight: FontWeight.bold,
        fontSize: 40,
      ),
      displaySmall: TextStyle(
        color: Colors.white,
        fontFamily: 'Quantico',
        fontWeight: FontWeight.bold,
        fontSize: 25,
      ),
      headlineLarge: TextStyle(
        color: Colors.white,
        fontFamily: 'Raleway',
        fontWeight: FontWeight.bold,
        fontSize: 25,
      ),
      headlineMedium: TextStyle(
        color: Colors.white,
        fontFamily: 'Raleway',
        fontWeight: FontWeight.bold,
        fontSize: 20,
      ),
      titleSmall: TextStyle(
        color: Colors.white,
        fontFamily: 'Alexandria',
        fontWeight: FontWeight.normal,
        fontSize: 16,
      ),
      bodyMedium: TextStyle(
        color: const Color.fromARGB(255, 194, 194, 194),
        fontFamily: 'Alexandria',
        fontWeight: FontWeight.normal,
        fontSize: 14,
      ),
      bodySmall: TextStyle(
        color: const Color.fromARGB(255, 194, 194, 194),
        fontFamily: 'Alexandria',
        fontWeight: FontWeight.normal,
        fontSize: 14,
      ),
    ),
    dividerTheme: DividerThemeData(
      //color: Color.fromARGB(255, 48, 48, 48)
      color: Color.fromARGB(255, 132, 26, 197),
    ),
    iconTheme: IconThemeData(color: Colors.white),
  );
}
