import 'package:flutter/material.dart';

class AppTheme {
  // Enhanced agricultural color palette
  static const Color primaryGreen = Color(0xFF2E7D32);    // Deep forest green
  static const Color lightGreen = Color(0xFF4CAF50);      // Fresh grass green
  static const Color darkGreen = Color(0xFF1B5E20);       // Pine forest
  static const Color earthBrown = Color(0xFF8D6E63);      // Rich soil
  static const Color wheatGold = Color(0xFFFFB300);       // Golden wheat
  static const Color skyBlue = Color(0xFF2196F3);         // Clear sky
  static const Color sunsetOrange = Color(0xFFFF8F00);    // Sunset/harvest
  static const Color warning = Color(0xFFFF5722);         // Alert red
  static const Color success = Color(0xFF4CAF50);         // Growth green
  static const Color error = Color(0xFFD32F2F);           // Danger red
  
  // High contrast colors for outdoor visibility
  static const Color textPrimary = Color(0xFF1B5E20);     // Dark green text
  static const Color textSecondary = Color(0xFF558B2F);   // Medium green
  static const Color background = Color(0xFFF1F8E9);      // Light green tint
  static const Color surface = Color(0xFFE8F5E8);         // Soft green surface

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryGreen,
        brightness: Brightness.light,
        primary: primaryGreen,
        secondary: sunsetOrange,
        error: error,
        surface: surface,
        background: background,
      ),
      
      // App Bar Theme - High contrast for outdoor use
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryGreen,
        foregroundColor: Colors.white,
        elevation: 4,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        iconTheme: IconThemeData(
          color: Colors.white,
          size: 28, // Larger icons for outdoor use
        ),
      ),
      
      // Elevated Button Theme - Big and accessible
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryGreen,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 56), // Big buttons
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
          elevation: 8,
        ),
      ),
      
      // Card Theme
      cardTheme: const CardThemeData(
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
        color: surface,
      ),
      
      // Icon Theme - Large icons for outdoor visibility
      iconTheme: const IconThemeData(
        size: 32,
        color: primaryGreen,
      ),
      
      // Text Theme - High contrast and readable
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: textPrimary,
        ),
        headlineMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: textPrimary,
        ),
        headlineSmall: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: textPrimary,
        ),
        titleLarge: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: textPrimary,
        ),
        titleMedium: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: textPrimary,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          color: textPrimary,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: textSecondary,
        ),
        labelLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      
      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryGreen, width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryGreen, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: darkGreen, width: 3),
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        labelStyle: const TextStyle(
          fontSize: 16,
          color: textSecondary,
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryGreen,
        brightness: Brightness.dark,
      ),
    );
  }
}

// Custom widget styles for dashboard cards
class DashboardCardStyle {
  static BoxDecoration cardDecoration = BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: Colors.grey.withOpacity(0.3),
        spreadRadius: 2,
        blurRadius: 10,
        offset: const Offset(0, 4),
      ),
    ],
  );
  
  static const TextStyle cardTitleStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppTheme.textPrimary,
  );
  
  static const TextStyle iconSize = TextStyle(fontSize: 48);
}