import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const Color _darkGrayBackground = Color(0xFF2B2B2B);

TextTheme _buildLightTextTheme() {
  return GoogleFonts.poppinsTextTheme(
    const TextTheme(
      bodyLarge: TextStyle(fontSize: 18, color: Colors.black),
      bodyMedium: TextStyle(fontSize: 16, color: Colors.black),
      labelMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Colors.black,
      ),
      bodySmall: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w100,
        color: Colors.black,
      ),
    ),
  ).copyWith(
    displayLarge: const TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.bold,
      color: Colors.black,
      fontFamily: 'Pepperidge Script',
    ),
    headlineSmall: const TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: Colors.black,
    ),
  );
}

TextTheme _buildDarkTextTheme() {
  return GoogleFonts.poppinsTextTheme(
    const TextTheme(
      bodyLarge: TextStyle(fontSize: 18, color: Colors.white),
      bodyMedium: TextStyle(fontSize: 16, color: Colors.white),
      labelMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Colors.white,
      ),
      bodySmall: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w100,
        color: Colors.white,
      ),
    ),
  ).copyWith(
    displayLarge: const TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.bold,
      color: Colors.white,
      fontFamily: 'Pepperidge Script',
    ),
    headlineSmall: const TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: Colors.white,
    ),
  );
}

ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  scaffoldBackgroundColor: Colors.white,
  primarySwatch: Colors.blue,
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.lightBlueAccent,
    brightness: Brightness.light,
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.lightBlue,
    foregroundColor: Colors.black,
    elevation: 0,
    centerTitle: true,
    titleTextStyle: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: Colors.black,
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: Colors.black,
      side: const BorderSide(color: Colors.blue),
    ),
  ),
  textTheme: _buildLightTextTheme(),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: Colors.red,
    selectedItemColor: Colors.white,
    unselectedItemColor: Colors.white70,
    elevation: 8.0,
  ),
  navigationBarTheme: NavigationBarThemeData(
    backgroundColor: Colors.red,
    indicatorColor: Colors.orange,
    iconTheme: MaterialStateProperty.resolveWith((states) {
      if (states.contains(MaterialState.selected)) {
        return const IconThemeData(color: Colors.white);
      }
      return const IconThemeData(color: Colors.white70);
    }),
    labelTextStyle: MaterialStateProperty.resolveWith((states) {
      if (states.contains(MaterialState.selected)) {
        return const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        );
      }
      return const TextStyle(
        color: Colors.white70,
      );
    }),
  ),
);

ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: _darkGrayBackground,
  canvasColor: _darkGrayBackground,
  primaryColor: _darkGrayBackground,
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.blueGrey,
    brightness: Brightness.dark,
    surface: _darkGrayBackground,
    background: _darkGrayBackground,
  ),
  navigationRailTheme: const NavigationRailThemeData(
    backgroundColor: _darkGrayBackground,
  ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: Colors.redAccent,
    selectedItemColor: Colors.white,
    unselectedItemColor: Colors.white70,
    elevation: 8.0,
  ),
  navigationBarTheme: NavigationBarThemeData(
    backgroundColor: Colors.redAccent,
    indicatorColor: Colors.orange,
    iconTheme: MaterialStateProperty.resolveWith((states) {
      if (states.contains(MaterialState.selected)) {
        return const IconThemeData(color: Colors.white);
      }
      return const IconThemeData(color: Colors.white70);
    }),
    labelTextStyle: MaterialStateProperty.resolveWith((states) {
      if (states.contains(MaterialState.selected)) {
        return const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        );
      }
      return const TextStyle(
        color: Colors.white70,
      );
    }),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: _darkGrayBackground,
    foregroundColor: Colors.white,
    elevation: 0,
    centerTitle: true,
    titleTextStyle: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.blueGrey,
      foregroundColor: Colors.white,
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: Colors.white,
      side: const BorderSide(color: Colors.white70),
    ),
  ),
  textTheme: _buildDarkTextTheme(),
);
