import 'package:flutter/material.dart';

class AppTheme {
  // Brand colors
  static const Color primary = Color(0xFF2D6A4F);      // Forest green
  static const Color primaryLight = Color(0xFF52B788);  // Light green
  static const Color accent = Color(0xFFD62828);        // Red for hard grades
  static const Color background = Color(0xFF0D1117);    // Dark background
  static const Color surface = Color(0xFF161B22);       // Card surface
  static const Color surfaceVariant = Color(0xFF21262D); // Elevated surface
  static const Color onBackground = Color(0xFFE6EDF3);  // Primary text
  static const Color onSurface = Color(0xFFB3B9C4);     // Secondary text
  static const Color divider = Color(0xFF30363D);       // Dividers

  // Grade colors (V0-V15)
  static const List<Color> gradeColors = [
    Color(0xFF4CAF50), // V0 - green
    Color(0xFF66BB6A), // V1
    Color(0xFF8BC34A), // V2
    Color(0xFFCDDC39), // V3
    Color(0xFFFFEB3B), // V4 - yellow
    Color(0xFFFFC107), // V5
    Color(0xFFFF9800), // V6
    Color(0xFFFF7043), // V7
    Color(0xFFFF5722), // V8 - orange/red
    Color(0xFFF44336), // V9
    Color(0xFFE53935), // V10
    Color(0xFFD32F2F), // V11
    Color(0xFFB71C1C), // V12 - dark red
    Color(0xFF880E4F), // V13
    Color(0xFF4A148C), // V14
    Color(0xFF1A237E), // V15 - dark blue/black
  ];

  static Color gradeColor(int vGrade) {
    if (vGrade < 0) return gradeColors[0];
    if (vGrade >= gradeColors.length) return gradeColors.last;
    return gradeColors[vGrade];
  }

  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: primary,
      secondary: primaryLight,
      surface: surface,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: onBackground,
    ),
    scaffoldBackgroundColor: background,
    appBarTheme: const AppBarTheme(
      backgroundColor: background,
      foregroundColor: onBackground,
      elevation: 0,
      centerTitle: true,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: surface,
      selectedItemColor: primaryLight,
      unselectedItemColor: onSurface,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),
    cardTheme: const CardThemeData(
      color: surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surfaceVariant,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      hintStyle: const TextStyle(color: onSurface),
    ),
    dividerColor: divider,
  );
}
