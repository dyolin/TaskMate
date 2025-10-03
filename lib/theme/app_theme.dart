import 'package:flutter/material.dart';

class AppTheme {
    //Color constants
    static const Color primaryColor = Color(0xFFFFCC00);
    static const Color backgroundColor = Colors.white;
    static const Color textColor = Colors.black;

    //main theme
    static ThemeData get lightTheme {
        return ThemeData(
            colorScheme: ColorScheme.fromSeed(
                seedColor: primaryColor,
                brightness: Brightness.light,
            ),
            useMaterial3: true,
            inputDecorationTheme: _inputDecorationTheme,
            elevatedButtonTheme: _elevatedButtonTheme,
        );
    }

    //Input Decoration Theme
    static InputDecorationTheme get _inputDecorationTheme {
        return InputDecorationTheme(
            filled: true,
            fillColor: Colors.grey[50],
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
            ),

            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: primaryColor, width: 2),
            ),

            errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFFFF0000), width: 2),
            ),

            focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFFFF0000), width: 2),
            ),

            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        );
    }

    //Elevated Button Theme
    static ElevatedButtonThemeData get _elevatedButtonTheme {
        return ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                elevation: 0,
                
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(vertical: 16)
            ),
        );
    }
}