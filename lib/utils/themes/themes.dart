import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:google_fonts/google_fonts.dart';

// ---------------------------------------------------------------------------
// Text size preference
// ---------------------------------------------------------------------------

enum TextSizeOption {
  petit,
  moyen,
  grand,
}

extension TextSizeScale on TextSizeOption {
  double get scaleFactor {
    switch (this) {
      case TextSizeOption.petit:
        return 0.85;
      case TextSizeOption.moyen:
        return 1.0;
      case TextSizeOption.grand:
        return 1.15;
    }
  }

  String get label {
    switch (this) {
      case TextSizeOption.petit:
        return 'Petit';
      case TextSizeOption.moyen:
        return 'Moyen';
      case TextSizeOption.grand:
        return 'Grand';
    }
  }
}

final textSizeProvider = StateProvider<TextSizeOption>((ref) {
  return TextSizeOption.moyen;
});

// ---------------------------------------------------------------------------
// Colors — use only where a BuildContext is unavailable (e.g. const widgets).
// Prefer Theme.of(context).colorScheme everywhere else.
// ---------------------------------------------------------------------------

class AppColors {
  // Brand
  static const Color primary = Color(0xFF3588F3);
  static const Color onPrimary = Color(0xFFFFFFFF);

  // Surfaces (light)
  static const Color surface = Color(0xFFF6FAFA);
  static const Color surfaceContainerLow = Color(0xFFF0F4F4);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);

  // Text
  static const Color onSurface = Color(0xFF181C1D);
  static const Color onSurfaceVariant = Color(0xFF3F4949);

  // Semantic
  static const Color error = Color(0xFFBA1A1A);
  static const Color tertiary = Color(0xFF604100);
}

// ---------------------------------------------------------------------------
// Typography — Manrope (headlines/body) + Inter (labels)
// ---------------------------------------------------------------------------

/// Standalone text theme builder — not tied to Flutter's TextTheme inheritance.
/// Call [CustomTextTheme.build] to get a [TextTheme] for use in [ThemeData].
class CustomTextTheme {
  const CustomTextTheme._();

  static TextTheme build(bool isDark, double textScale) {
    final onSurface = isDark ? const Color(0xFFDCE4E4) : AppColors.primary;
    final muted = isDark ? const Color(0xFFBEC8C8) : AppColors.onSurfaceVariant;
    const editorialSpacing = -0.32;

    final manrope = GoogleFonts.manropeTextTheme();
    final inter = GoogleFonts.interTextTheme();

    return TextTheme(
      displayLarge: manrope.displayLarge?.copyWith(color: onSurface, fontWeight: FontWeight.w800, fontSize: 57 * textScale, letterSpacing: editorialSpacing, height: 1.12),
      displayMedium: manrope.displayMedium?.copyWith(color: onSurface, fontWeight: FontWeight.w800, fontSize: 45 * textScale, letterSpacing: editorialSpacing, height: 1.16),
      displaySmall: manrope.displaySmall?.copyWith(color: onSurface, fontWeight: FontWeight.w800, fontSize: 36 * textScale, letterSpacing: editorialSpacing, height: 1.22),

      headlineLarge: manrope.headlineLarge?.copyWith(color: onSurface, fontWeight: FontWeight.w800, fontSize: 32 * textScale, letterSpacing: editorialSpacing, height: 1.25),
      headlineMedium: manrope.headlineMedium?.copyWith(color: onSurface, fontWeight: FontWeight.w700, fontSize: 28 * textScale, letterSpacing: editorialSpacing, height: 1.29),
      headlineSmall: manrope.headlineSmall?.copyWith(color: onSurface, fontWeight: FontWeight.w700, fontSize: 24 * textScale, letterSpacing: editorialSpacing, height: 1.33),

      titleLarge: manrope.titleLarge?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w700, fontSize: 22 * textScale, height: 1.27),
      titleMedium: manrope.titleMedium?.copyWith(color: onSurface, fontWeight: FontWeight.w700, fontSize: 16 * textScale, height: 1.5),
      titleSmall: manrope.titleSmall?.copyWith(color: muted, fontWeight: FontWeight.w600, fontSize: 14 * textScale, height: 1.43),

      bodyLarge: manrope.bodyLarge?.copyWith(color: onSurface, fontSize: 16 * textScale, height: 1.5),
      bodyMedium: manrope.bodyMedium?.copyWith(color: onSurface, fontSize: 14 * textScale, height: 1.43),
      bodySmall: manrope.bodySmall?.copyWith(color: muted, fontSize: 12 * textScale, height: 1.33),

      labelLarge: inter.labelLarge?.copyWith(color: onSurface, fontWeight: FontWeight.w600, fontSize: 14 * textScale),
      labelMedium: inter.labelMedium?.copyWith(color: muted, fontWeight: FontWeight.w500, fontSize: 12 * textScale),
      labelSmall: inter.labelSmall?.copyWith(color: muted, fontWeight: FontWeight.w500, fontSize: 11 * textScale),
    );
  }
}

// ---------------------------------------------------------------------------
// Light theme
// ---------------------------------------------------------------------------

ThemeData getLightTheme(BuildContext context, {double textScale = 1.0}) {
  final text = CustomTextTheme.build(false, textScale);

  return ThemeData(
    useMaterial3: true,
    fontFamily: GoogleFonts.manrope().fontFamily,
    textTheme: text,
    primaryTextTheme: text,
    scaffoldBackgroundColor: AppColors.surface,
    primaryColor: AppColors.primary,

    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      primaryContainer: Color(0xFFCCE8E8),
      onPrimaryContainer: Color(0xFF002020),
      secondary: Color(0xFF4A6363),
      onSecondary: Color(0xFFFFFFFF),
      secondaryContainer: Color(0xFFCCE8E8),
      onSecondaryContainer: Color(0xFF051F1F),
      tertiary: AppColors.tertiary,
      onTertiary: Color(0xFFFFFFFF),
      surface: AppColors.surface,
      onSurface: AppColors.onSurface,
      onSurfaceVariant: AppColors.onSurfaceVariant,
      surfaceContainerLowest: AppColors.surfaceContainerLowest,
      surfaceContainerLow: AppColors.surfaceContainerLow,
      surfaceContainer: Color(0xFFEAF0F0),
      surfaceContainerHigh: Color(0xFFE4EEEE),
      outline: Color(0xFF6F7979),
      outlineVariant: Color(0xFFBEC8C8),
      error: AppColors.error,
      onError: Color(0xFFFFFFFF),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        shape: const StadiumBorder(),
        elevation: 0,
        shadowColor: Colors.transparent,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primary,
        shape: const StadiumBorder(),
      ),
    ),

    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: Color(0xFFE4EEEE),
      border: UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFBEC8C8))),
      enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFBEC8C8))),
      focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.primary, width: 2)),
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    ),

    cardTheme: CardThemeData(
      color: AppColors.surfaceContainerLowest,
      elevation: 0,
      shadowColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      margin: EdgeInsets.zero,
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.surface,
      foregroundColor: AppColors.onSurface,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: text.titleLarge,
    ),

    chipTheme: ChipThemeData(
      backgroundColor: const Color(0xFFCCE8E8),
      selectedColor: AppColors.primary,
      labelStyle: text.labelMedium,
      shape: const StadiumBorder(),
      side: BorderSide.none,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    ),

    dividerTheme: const DividerThemeData(color: Colors.transparent, space: 0, thickness: 0),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.onPrimary,
      elevation: 0,
      shape: const StadiumBorder(),
    ),
  );
}

// ---------------------------------------------------------------------------
// Dark theme
// ---------------------------------------------------------------------------

ThemeData getDarkTheme(BuildContext context, {double textScale = 1.0}) {
  final text = CustomTextTheme.build(true, textScale);

  return ThemeData(
    useMaterial3: true,
    fontFamily: GoogleFonts.manrope().fontFamily,
    textTheme: text,
    primaryTextTheme: text,
    scaffoldBackgroundColor: const Color(0xFF0E1A1A),
    primaryColor: AppColors.primary,

    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF6FF7F3),
      onPrimary: Color(0xFF002020),
      primaryContainer: AppColors.primary,
      onPrimaryContainer: Color(0xFF6FF7F3),
      secondary: Color(0xFFCCE8E8),
      onSecondary: Color(0xFF051F1F),
      secondaryContainer: Color(0xFF4A6363),
      onSecondaryContainer: Color(0xFFCCE8E8),
      tertiary: Color(0xFFFFDDB3),
      onTertiary: Color(0xFF211200),
      surface: Color(0xFF0E1A1A),
      onSurface: Color(0xFFDCE4E4),
      onSurfaceVariant: Color(0xFFBEC8C8),
      surfaceContainerLowest: Color(0xFF0A1414),
      surfaceContainerLow: Color(0xFF162222),
      surfaceContainer: Color(0xFF1C2A2A),
      surfaceContainerHigh: Color(0xFF223232),
      outline: Color(0xFFBEC8C8),
      outlineVariant: Color(0xFF223232),
      error: AppColors.error,
      onError: Color(0xFFFFFFFF),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF6FF7F3),
        foregroundColor: const Color(0xFF002020),
        shape: const StadiumBorder(),
        elevation: 0,
        shadowColor: Colors.transparent,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: const Color(0xFF6FF7F3),
        shape: const StadiumBorder(),
      ),
    ),

    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: Color(0xFF223232),
      border: UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFBEC8C8))),
      enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFBEC8C8))),
      focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFF6FF7F3), width: 2)),
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    ),

    cardTheme: CardThemeData(
      color: const Color(0xFF0A1414),
      elevation: 0,
      shadowColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      margin: EdgeInsets.zero,
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: const Color(0xFF0E1A1A),
      foregroundColor: const Color(0xFFDCE4E4),
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: text.titleLarge,
    ),

    chipTheme: ChipThemeData(
      backgroundColor: const Color(0xFF4A6363),
      selectedColor: const Color(0xFF6FF7F3),
      labelStyle: text.labelMedium,
      shape: const StadiumBorder(),
      side: BorderSide.none,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    ),

    dividerTheme: const DividerThemeData(color: Colors.transparent, space: 0, thickness: 0),

    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Color(0xFF6FF7F3),
      foregroundColor: Color(0xFF002020),
      elevation: 0,
      shape: StadiumBorder(),
    ),
  );
}
