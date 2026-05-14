import 'package:flutter/material.dart';
import 'package:gharse_mobile/config/tokens.dart';

/// Material 3 theme seeded from brand tokens.
///
/// One spot to change typography / spacing / colour application across every
/// Material widget. Component-level customisation should still go through
/// `Theme.of(context)` rather than literals.
class GsTheme {
  /// Builds the light theme. We don't ship a dark theme today.
  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: GsColors.green,
      surface: GsColors.canvas,
      primary: GsColors.green,
      secondary: GsColors.saffron,
      tertiary: GsColors.brass,
      error: GsColors.danger,
    );

    final textTheme = const TextTheme(
      // Display — used for hero headers and big section openings.
      displayLarge: TextStyle(
        fontSize: GsType.display,
        fontWeight: FontWeight.w900,
        letterSpacing: -0.02 * GsType.display,
        height: 1.05,
      ),
      displayMedium: TextStyle(
        fontSize: GsType.xxl,
        fontWeight: FontWeight.w900,
        letterSpacing: -0.015 * GsType.xxl,
        height: 1.1,
      ),

      // Headline — card titles, section heroes within feature screens.
      headlineMedium: TextStyle(
        fontSize: GsType.xl,
        fontWeight: FontWeight.w900,
        letterSpacing: -0.01 * GsType.xl,
        height: 1.15,
      ),
      headlineSmall: TextStyle(
        fontSize: GsType.lg,
        fontWeight: FontWeight.w800,
        height: 1.2,
      ),

      // Title — list-row titles, button labels.
      titleMedium: TextStyle(
        fontSize: GsType.md,
        fontWeight: FontWeight.w800,
        height: 1.3,
      ),
      titleSmall: TextStyle(
        fontSize: GsType.sm,
        fontWeight: FontWeight.w700,
        height: 1.3,
      ),

      // Body — running text.
      bodyLarge: TextStyle(
        fontSize: GsType.md,
        fontWeight: FontWeight.w400,
        height: 1.5,
      ),
      bodyMedium: TextStyle(
        fontSize: GsType.sm,
        fontWeight: FontWeight.w500,
        height: 1.5,
      ),
      bodySmall: TextStyle(
        fontSize: GsType.xs,
        fontWeight: FontWeight.w500,
        height: 1.45,
      ),

      // Label — pills, kickers, status chips.
      labelLarge: TextStyle(
        fontSize: GsType.sm,
        fontWeight: FontWeight.w800,
      ),
      labelMedium: TextStyle(
        fontSize: GsType.xs,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.5,
      ),
      labelSmall: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.6,
      ),
    ).apply(
      bodyColor: GsColors.ink,
      displayColor: GsColors.ink,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: GsColors.cream,
      // TODO(fonts): set fontFamily to 'Inter' once the TTF assets are bundled.
      // fontFamily set via TextTheme once font assets are bundled
      textTheme: textTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: GsColors.canvas,
        foregroundColor: GsColors.ink,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: GsColors.ink,
          fontSize: GsType.xl,
          fontWeight: FontWeight.w900,
          letterSpacing: -0.01 * GsType.xl,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(GsSpacing.primaryTap),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(GsRadius.lg),
          ),
          textStyle: const TextStyle(
            fontSize: GsType.md,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(GsSpacing.minTap),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(GsRadius.lg),
          ),
          side: const BorderSide(color: GsColors.line, width: 1.5),
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(GsRadius.lg),
          side: const BorderSide(color: GsColors.line),
        ),
        color: GsColors.canvas,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: GsColors.canvas,
        selectedItemColor: GsColors.green,
        unselectedItemColor: GsColors.ink2,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w800,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w800,
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: GsColors.line,
        thickness: 1,
        space: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: GsColors.canvas,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(GsRadius.md),
          borderSide: const BorderSide(color: GsColors.line),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg,
          vertical: GsSpacing.md,
        ),
      ),
    );
  }
}
