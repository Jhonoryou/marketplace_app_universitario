import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.backgroundLight,
      primaryColor: AppColors.primaryRed,
      fontFamily: 'Inter',
      colorScheme: const ColorScheme.light(
        primary: AppColors.primaryRed,
        secondary: AppColors.secondaryRed,
        surface: AppColors.surfaceWhite,
      ),
      textTheme: _buildTextTheme(AppColors.textDark, AppColors.textMuted),
      appBarTheme: _buildAppBarTheme(AppColors.primaryRed, AppColors.white),
      cardTheme: _buildCardTheme(AppColors.surfaceWhite, AppColors.slate200),
      elevatedButtonTheme: _buildElevatedButtonTheme(AppColors.primaryRed, AppColors.white),
      outlinedButtonTheme: _buildOutlinedButtonTheme(AppColors.primaryRed),
      inputDecorationTheme: _buildInputTheme(AppColors.white, AppColors.slate200, AppColors.primaryRed),
      bottomNavigationBarTheme: _buildBottomNavTheme(AppColors.primaryRed, AppColors.slate400),
      dialogTheme: _buildDialogTheme(AppColors.surfaceWhite),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.backgroundDark,
      primaryColor: AppColors.primaryRed,
      fontFamily: 'Inter',
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primaryRed,
        secondary: AppColors.secondaryRed,
        surface: AppColors.surfaceDark,
      ),
      textTheme: _buildTextTheme(AppColors.textLight, AppColors.slate400),
      appBarTheme: _buildAppBarTheme(AppColors.backgroundDark, AppColors.white),
      cardTheme: _buildCardTheme(AppColors.surfaceDark, AppColors.slate700),
      elevatedButtonTheme: _buildElevatedButtonTheme(AppColors.primaryRed, AppColors.white),
      outlinedButtonTheme: _buildOutlinedButtonTheme(AppColors.primaryRed),
      inputDecorationTheme: _buildInputTheme(AppColors.slate800, AppColors.slate700, AppColors.primaryRed),
      bottomNavigationBarTheme: _buildBottomNavTheme(AppColors.primaryRed, AppColors.slate500),
      dialogTheme: _buildDialogTheme(AppColors.surfaceDark),
    );
  }

  static TextTheme _buildTextTheme(Color mainColor, Color mutedColor) {
    return TextTheme(
      displayLarge: TextStyle(color: mainColor, fontWeight: FontWeight.w900, letterSpacing: -1.5),
      displayMedium: TextStyle(color: mainColor, fontWeight: FontWeight.w800, letterSpacing: -0.5),
      displaySmall: TextStyle(color: mainColor, fontWeight: FontWeight.w700),
      headlineMedium: TextStyle(color: mainColor, fontWeight: FontWeight.w800, letterSpacing: -0.5),
      titleLarge: TextStyle(color: mainColor, fontWeight: FontWeight.w700),
      titleMedium: TextStyle(color: mainColor, fontWeight: FontWeight.w600),
      bodyLarge: TextStyle(color: mainColor),
      bodyMedium: TextStyle(color: mutedColor),
      labelLarge: TextStyle(color: mainColor, fontWeight: FontWeight.w800, letterSpacing: 0.5),
    );
  }

  static AppBarTheme _buildAppBarTheme(Color bgColor, Color iconColor) {
    return AppBarTheme(
      backgroundColor: bgColor,
      elevation: 0,
      iconTheme: IconThemeData(color: iconColor),
      titleTextStyle: TextStyle(color: iconColor, fontWeight: FontWeight.w900, fontSize: 20, letterSpacing: -0.5),
    );
  }

  static CardThemeData _buildCardTheme(Color bgColor, Color borderColor) {
    return CardThemeData(
      color: bgColor,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: borderColor, width: 1),
      ),
      margin: EdgeInsets.zero,
    );
  }

  static ElevatedButtonThemeData _buildElevatedButtonTheme(Color bgColor, Color fgColor) {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        foregroundColor: fgColor,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        textStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, letterSpacing: 0.5),
      ),
    );
  }

  static OutlinedButtonThemeData _buildOutlinedButtonTheme(Color color) {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: color,
        side: BorderSide(color: color, width: 1.5),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        textStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, letterSpacing: 0.5),
      ),
    );
  }

  static InputDecorationTheme _buildInputTheme(Color fill, Color border, Color focus) {
    return InputDecorationTheme(
      filled: true,
      fillColor: fill,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: border, width: 1)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: focus, width: 2)),
      errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppColors.secondaryRed, width: 2)),
      focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppColors.secondaryRed, width: 2)),
      labelStyle: TextStyle(color: AppColors.slate500, fontSize: 14),
      hintStyle: TextStyle(color: AppColors.slate400, fontSize: 14),
    );
  }

  static BottomNavigationBarThemeData _buildBottomNavTheme(Color selected, Color unselected) {
    return BottomNavigationBarThemeData(
      backgroundColor: Colors.transparent,
      elevation: 0,
      selectedItemColor: selected,
      unselectedItemColor: unselected,
      selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
      unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
    );
  }

  static DialogThemeData _buildDialogTheme(Color bg) {
    return DialogThemeData(
      backgroundColor: bg,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      elevation: 0,
    );
  }
}