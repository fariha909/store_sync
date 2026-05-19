import 'package:flutter/material.dart';

class AppTheme {

  static ThemeData lightTheme = ThemeData(

    useMaterial3: true,

    scaffoldBackgroundColor:
        const Color(0xFFF5F7FA),

    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.deepPurple,
    ),

    appBarTheme: const AppBarTheme(

      backgroundColor: Colors.white,

      foregroundColor: Colors.black,

      elevation: 0,

      centerTitle: true,
    ),

    inputDecorationTheme:
        InputDecorationTheme(

      filled: true,

      fillColor: Colors.white,

      border: OutlineInputBorder(

        borderRadius:
            BorderRadius.circular(16),

        borderSide: BorderSide.none,
      ),

      contentPadding:
          const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 18,
      ),
    ),

    elevatedButtonTheme:
        ElevatedButtonThemeData(

      style: ElevatedButton.styleFrom(

        minimumSize:
            const Size(double.infinity, 55),

        shape: RoundedRectangleBorder(

          borderRadius:
              BorderRadius.circular(16),
        ),
      ),
    ),
  );
}