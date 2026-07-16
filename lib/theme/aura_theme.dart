import 'package:flutter/material.dart';

class AuraColors {
  AuraColors._();

  static const Color background = Color(0xFF0B0F14);
  static const Color surface = Color(0xFF101419);
  static const Color surfaceDim = Color(0xFF101419);
  static const Color surfaceBright = Color(0xFF36393F);
  static const Color surfaceContainerLowest = Color(0xFF0B0E13);
  static const Color surfaceContainerLow = Color(0xFF181C21);
  static const Color surfaceContainer = Color(0xFF1C2025);
  static const Color surfaceContainerHigh = Color(0xFF272A30);
  static const Color surfaceContainerHighest = Color(0xFF32353B);
  static const Color surfaceVariant = Color(0xFF32353B);

  static const Color onSurface = Color(0xFFE0E2EA);
  static const Color onSurfaceVariant = Color(0xFFC0C7D3);
  static const Color onBackground = Color(0xFFE0E2EA);

  static const Color primary = Color(0xFFA1C9FF);
  static const Color primaryContainer = Color(0xFF5AA9FF);
  static const Color onPrimary = Color(0xFF00325A);
  static const Color onPrimaryContainer = Color(0xFF003D6C);

  static const Color secondary = Color(0xFF6BD5EC);
  static const Color secondaryContainer = Color(0xFF249EB4);
  static const Color onSecondary = Color(0xFF00363F);
  static const Color onSecondaryContainer = Color(0xFF002F37);

  static const Color tertiary = Color(0xFFC3C6CE);
  static const Color tertiaryContainer = Color(0xFFA2A5AC);

  static const Color error = Color(0xFFFFB4AB);
  static const Color errorContainer = Color(0xFF93000A);
  static const Color onError = Color(0xFF690005);
  static const Color onErrorContainer = Color(0xFFFFDAD6);

  static const Color outline = Color(0xFF8A919D);
  static const Color outlineVariant = Color(0xFF404751);

  static const Color glassBorder = Color(0x14FFFFFF);
  static const Color glassBackground = Color(0x08FFFFFF);

  static const Color successGreen = Color(0xFF4CAF50);
  static const Color warningAmber = Color(0xFFF59E0B);
  static const Color criticalRed = Color(0xFFEF4444);
}

class AuraTheme {
  AuraTheme._();

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      useMaterial3: true,
      scaffoldBackgroundColor: AuraColors.background,
      colorScheme: const ColorScheme.dark(
        surface: AuraColors.surface,
        onSurface: AuraColors.onSurface,
        primary: AuraColors.primary,
        onPrimary: AuraColors.onPrimary,
        primaryContainer: AuraColors.primaryContainer,
        onPrimaryContainer: AuraColors.onPrimaryContainer,
        secondary: AuraColors.secondary,
        onSecondary: AuraColors.onSecondary,
        secondaryContainer: AuraColors.secondaryContainer,
        onSecondaryContainer: AuraColors.onSecondaryContainer,
        tertiary: AuraColors.tertiary,
        error: AuraColors.error,
        onError: AuraColors.onError,
        errorContainer: AuraColors.errorContainer,
        onErrorContainer: AuraColors.onErrorContainer,
        outline: AuraColors.outline,
        outlineVariant: AuraColors.outlineVariant,
        surfaceContainerLowest: AuraColors.surfaceContainerLowest,
        surfaceContainerLow: AuraColors.surfaceContainerLow,
        surfaceContainer: AuraColors.surfaceContainer,
        surfaceContainerHigh: AuraColors.surfaceContainerHigh,
        surfaceContainerHighest: AuraColors.surfaceContainerHighest,
      ),
      fontFamily: 'Inter',
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 48,
          fontWeight: FontWeight.w600,
          height: 56 / 48,
          letterSpacing: -0.02,
          color: AuraColors.onSurface,
        ),
        headlineLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w600,
          height: 40 / 32,
          letterSpacing: -0.01,
          color: AuraColors.onSurface,
        ),
        headlineMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          height: 32 / 24,
          color: AuraColors.onSurface,
        ),
        titleMedium: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          height: 24 / 18,
          color: AuraColors.onSurface,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          height: 24 / 16,
          color: AuraColors.onSurface,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          height: 20 / 14,
          color: AuraColors.onSurface,
        ),
        labelSmall: TextStyle(
          fontFamily: 'Geist',
          fontSize: 12,
          fontWeight: FontWeight.w500,
          height: 16 / 12,
          letterSpacing: 0.05,
          color: AuraColors.onSurfaceVariant,
        ),
      ),
      iconTheme: const IconThemeData(
        color: AuraColors.primary,
        size: 24,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: 'Inter',
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: AuraColors.onSurface,
        ),
      ),
    );
  }
}
