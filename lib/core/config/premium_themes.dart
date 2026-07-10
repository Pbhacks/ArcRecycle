import "package:flutter/material.dart";

/// Premium themes for BinGold matching the modern dark UI design
/// Two themes: Midnight (dark) and Crystal Fall (light with blue accents)

// ============================================================================
// THEME-AWARE COLOR EXTENSION
// ============================================================================

extension ThemeColorsExtension on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
  
  // Primary text (white on dark, near-black on light)
  Color get textPrimary => isDark ? Colors.white : const Color(0xFF1C1C1E);
  
  // Secondary text (grey on both)
  Color get textSecondary => isDark ? const Color(0xFF9E9E9E) : const Color(0xFF636366);
  
  // Tertiary text (lighter grey)
  Color get textTertiary => isDark ? const Color(0xFF6B6B6B) : const Color(0xFF8E8E93);
  
  // Surface colors
  Color get surface => isDark ? PremiumColors.surfaceDark : Colors.white;
  Color get surfaceSecondary => isDark ? PremiumColors.surfaceDark2 : const Color(0xFFF5F5F5);
  Color get cardColor => isDark ? PremiumColors.cardDark : Colors.white;
  
  // Accent (adaptive)
  Color get accent => isDark ? PremiumColors.accent : PremiumColors.blue;
  
  // Border/divider color
  Color get dividerColor => isDark ? const Color(0xFF2C2C2E) : const Color(0xFFE5E5EA);
  
  // Text with opacity helpers
  Color textPrimaryWithOpacity(double opacity) => textPrimary.withValues(alpha: opacity);
  Color textSecondaryWithOpacity(double opacity) => textSecondary.withValues(alpha: opacity);
}

// ============================================================================
// PREMIUM COLOR PALETTES - MATCHING ATTACHED DESIGN
// ============================================================================

class PremiumColors {
  // Primary accent - Pink/Magenta gradient (from attached design)
  static const accent = Color(0xFFE91E8C);
  static const accentLight = Color(0xFFFF4DA6);
  static const accentDark = Color(0xFFD10070);
  
  // Secondary - Orange/Coral
  static const orange = Color(0xFFFF6B35);
  static const orangeLight = Color(0xFFFF8F5C);
  static const coral = Color(0xFFFF5757);
  
  // Purple accents
  static const purple = Color(0xFF9D4EDD);
  static const purpleLight = Color(0xFFBB86FC);
  static const purpleDark = Color(0xFF7B2CBF);
  
  // Blue accents (for Crystal Fall theme)
  static const blue = Color(0xFF0A84FF);
  static const blueLight = Color(0xFF5AC8FA);
  static const blueDark = Color(0xFF0066CC);
  static const crystalBlue = Color(0xFF4FC3F7);
  static const iceBlue = Color(0xFFB3E5FC);
  
  // Gold accents (for achievements/XP)
  static const gold = Color(0xFFFFD700);
  static const goldDark = Color(0xFFD4AF37);
  static const gold500 = Color(0xFFFFD700);
  static const gold600 = Color(0xFFE6C200);
  static const gold700 = Color(0xFFD4AF37);
  static const goldShimmer = Color(0xFFF0E68C);
  
  // Ruby/Red accents
  static const ruby = Color(0xFFE31C5F);
  static const crimson = Color(0xFFDC143C);
  
  // Dark surface colors (matching attached design)
  static const obsidian = Color(0xFF0A0A0A);
  static const surfaceDark = Color(0xFF0D0D0D);
  static const surfaceDark2 = Color(0xFF151515);
  static const surfaceDark3 = Color(0xFF1F1F1F);
  static const cardDark = Color(0xFF1A1A1A);
  
  // Surface colors - Light theme
  static const surfaceLight = Color(0xFFF2F2F7);
  static const surfaceLight2 = Color(0xFFFFFFFF);
  static const cardLight = Color(0xFFFFFFFF);
  
  // Text colors
  static const textPrimary = Color(0xFFFFFFFF);
  static const textSecondary = Color(0xFF9E9E9E);
  static const textTertiary = Color(0xFF6B6B6B);
  
  // Status colors
  static const success = Color(0xFF34C759);
  static const warning = Color(0xFFFF9500);
  static const error = Color(0xFFFF3B30);
  
  // Gradient presets (matching attached design - pink/orange)
  static const gradientPrimary = [Color(0xFFE91E8C), Color(0xFFFF6B35)];
  static const gradientPurple = [Color(0xFF9D4EDD), Color(0xFFE91E8C)];
  static const gradientOrange = [Color(0xFFFF6B35), Color(0xFFFF9500)];
  static const gradientPink = [Color(0xFFFF2D55), Color(0xFFFF6B9D)];
  static const gradientFire = [Color(0xFFFF6B35), Color(0xFFE91E8C)];
}

// ============================================================================
// THEME: MIDNIGHT (Primary Dark Theme)
// ============================================================================

final ThemeData midnightTheme = ThemeData(
  brightness: Brightness.dark,
  useMaterial3: true,
  scaffoldBackgroundColor: PremiumColors.surfaceDark,
  fontFamily: "SF Pro Display",
  colorScheme: const ColorScheme.dark(
    primary: PremiumColors.accent,
    onPrimary: Colors.black,
    secondary: PremiumColors.blue,
    onSecondary: Colors.white,
    tertiary: PremiumColors.purple,
    surface: PremiumColors.surfaceDark2,
    onSurface: PremiumColors.textPrimary,
    surfaceContainerHighest: PremiumColors.surfaceDark3,
    error: PremiumColors.error,
    onError: Colors.white,
  ),
  cardTheme: CardThemeData(
    color: PremiumColors.cardDark,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: PremiumColors.accent,
      foregroundColor: Colors.black,
      elevation: 0,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      textStyle: const TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 16,
      ),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: PremiumColors.accent,
      side: const BorderSide(color: PremiumColors.accent, width: 1.5),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  ),
  iconTheme: const IconThemeData(color: PremiumColors.accent, size: 24),
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.transparent,
    elevation: 0,
    centerTitle: false,
    titleTextStyle: TextStyle(
      color: PremiumColors.textPrimary,
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),
    iconTheme: IconThemeData(color: PremiumColors.textPrimary),
  ),
  textTheme: const TextTheme(
    displayLarge: TextStyle(color: PremiumColors.textPrimary, fontWeight: FontWeight.w700, fontSize: 34, letterSpacing: -0.5),
    displayMedium: TextStyle(color: PremiumColors.textPrimary, fontWeight: FontWeight.w600, fontSize: 28),
    displaySmall: TextStyle(color: PremiumColors.textPrimary, fontWeight: FontWeight.w600, fontSize: 24),
    headlineLarge: TextStyle(color: PremiumColors.textPrimary, fontWeight: FontWeight.w600, fontSize: 22),
    headlineMedium: TextStyle(color: PremiumColors.textPrimary, fontWeight: FontWeight.w600, fontSize: 20),
    headlineSmall: TextStyle(color: PremiumColors.textPrimary, fontWeight: FontWeight.w600, fontSize: 18),
    titleLarge: TextStyle(color: PremiumColors.textPrimary, fontWeight: FontWeight.w600, fontSize: 17),
    titleMedium: TextStyle(color: PremiumColors.textSecondary, fontWeight: FontWeight.w500, fontSize: 15),
    titleSmall: TextStyle(color: PremiumColors.textTertiary, fontWeight: FontWeight.w500, fontSize: 13),
    bodyLarge: TextStyle(color: PremiumColors.textPrimary, fontSize: 17, height: 1.5),
    bodyMedium: TextStyle(color: PremiumColors.textSecondary, fontSize: 15, height: 1.5),
    bodySmall: TextStyle(color: PremiumColors.textTertiary, fontSize: 13),
    labelLarge: TextStyle(color: PremiumColors.accent, fontWeight: FontWeight.w600, fontSize: 15),
    labelMedium: TextStyle(color: PremiumColors.textSecondary, fontWeight: FontWeight.w500, fontSize: 13),
    labelSmall: TextStyle(color: PremiumColors.textTertiary, fontSize: 11),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: PremiumColors.surfaceDark3,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: PremiumColors.accent, width: 2),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    hintStyle: const TextStyle(color: PremiumColors.textTertiary),
  ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: PremiumColors.surfaceDark2,
    selectedItemColor: PremiumColors.accent,
    unselectedItemColor: PremiumColors.textTertiary,
    type: BottomNavigationBarType.fixed,
    elevation: 0,
  ),
  dividerTheme: const DividerThemeData(
    color: PremiumColors.surfaceDark3,
    thickness: 0.5,
  ),
  chipTheme: ChipThemeData(
    backgroundColor: PremiumColors.surfaceDark3,
    labelStyle: const TextStyle(color: PremiumColors.textPrimary, fontSize: 13),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    side: BorderSide.none,
  ),
);

// ============================================================================
// THEME: CRYSTAL FALL (Light Theme with Blue/White aesthetics)
// ============================================================================

final ThemeData crystalFallTheme = ThemeData(
  brightness: Brightness.light,
  useMaterial3: true,
  scaffoldBackgroundColor: Colors.white,
  fontFamily: "SF Pro Display",
  colorScheme: const ColorScheme.light(
    primary: PremiumColors.blue,
    onPrimary: Colors.white,
    secondary: PremiumColors.crystalBlue,
    onSecondary: Colors.white,
    tertiary: PremiumColors.iceBlue,
    surface: Colors.white,
    onSurface: Color(0xFF1C1C1E),
    surfaceContainerHighest: Color(0xFFF5F5F5),
    error: PremiumColors.error,
    onError: Colors.white,
  ),
  cardTheme: CardThemeData(
    color: Colors.white,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
    surfaceTintColor: Colors.transparent,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: PremiumColors.blue,
      foregroundColor: Colors.white,
      elevation: 0,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      textStyle: const TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 16,
      ),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: PremiumColors.blue,
      side: const BorderSide(color: PremiumColors.blue, width: 1.5),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  ),
  iconTheme: const IconThemeData(color: PremiumColors.blue, size: 24),
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.transparent,
    elevation: 0,
    centerTitle: false,
    titleTextStyle: TextStyle(
      color: Color(0xFF1C1C1E),
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),
    iconTheme: IconThemeData(color: Color(0xFF1C1C1E)),
  ),
  textTheme: const TextTheme(
    displayLarge: TextStyle(color: Color(0xFF1C1C1E), fontWeight: FontWeight.w700, fontSize: 34, letterSpacing: -0.5),
    displayMedium: TextStyle(color: Color(0xFF1C1C1E), fontWeight: FontWeight.w600, fontSize: 28),
    displaySmall: TextStyle(color: Color(0xFF1C1C1E), fontWeight: FontWeight.w600, fontSize: 24),
    headlineLarge: TextStyle(color: Color(0xFF1C1C1E), fontWeight: FontWeight.w600, fontSize: 22),
    headlineMedium: TextStyle(color: Color(0xFF1C1C1E), fontWeight: FontWeight.w600, fontSize: 20),
    headlineSmall: TextStyle(color: Color(0xFF1C1C1E), fontWeight: FontWeight.w600, fontSize: 18),
    titleLarge: TextStyle(color: Color(0xFF1C1C1E), fontWeight: FontWeight.w600, fontSize: 17),
    titleMedium: TextStyle(color: Color(0xFF636366), fontWeight: FontWeight.w500, fontSize: 15),
    titleSmall: TextStyle(color: Color(0xFF8E8E93), fontWeight: FontWeight.w500, fontSize: 13),
    bodyLarge: TextStyle(color: Color(0xFF1C1C1E), fontSize: 17, height: 1.5),
    bodyMedium: TextStyle(color: Color(0xFF636366), fontSize: 15, height: 1.5),
    bodySmall: TextStyle(color: Color(0xFF8E8E93), fontSize: 13),
    labelLarge: TextStyle(color: PremiumColors.blue, fontWeight: FontWeight.w600, fontSize: 15),
    labelMedium: TextStyle(color: Color(0xFF636366), fontWeight: FontWeight.w500, fontSize: 13),
    labelSmall: TextStyle(color: Color(0xFF8E8E93), fontSize: 11),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: const Color(0xFFF5F5F5),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: PremiumColors.blue, width: 2),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    hintStyle: const TextStyle(color: Color(0xFF8E8E93)),
  ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: Colors.white,
    selectedItemColor: PremiumColors.blue,
    unselectedItemColor: Color(0xFF8E8E93),
    type: BottomNavigationBarType.fixed,
    elevation: 0,
  ),
  dividerTheme: const DividerThemeData(
    color: Color(0xFFE5E5EA),
    thickness: 0.5,
  ),
  chipTheme: ChipThemeData(
    backgroundColor: const Color(0xFFF5F5F5),
    labelStyle: const TextStyle(color: Color(0xFF1C1C1E), fontSize: 13),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    side: BorderSide.none,
  ),
);

// ============================================================================
// THEME ENUM
// ============================================================================

enum AppTheme {
  midnight,
  crystalFall,
}

extension AppThemeExtension on AppTheme {
  ThemeData get themeData {
    switch (this) {
      case AppTheme.midnight:
        return midnightTheme;
      case AppTheme.crystalFall:
        return crystalFallTheme;
    }
  }

  String get displayName {
    switch (this) {
      case AppTheme.midnight:
        return 'Midnight';
      case AppTheme.crystalFall:
        return 'Crystal Fall';
    }
  }

  String get description {
    switch (this) {
      case AppTheme.midnight:
        return 'Dark mode with vibrant gradients';
      case AppTheme.crystalFall:
        return 'Light mode with icy blue accents';
    }
  }

  List<Color> get previewColors {
    switch (this) {
      case AppTheme.midnight:
        return [PremiumColors.surfaceDark, PremiumColors.accent, PremiumColors.purple];
      case AppTheme.crystalFall:
        return [Colors.white, PremiumColors.blue, PremiumColors.crystalBlue];
    }
  }

  bool get isDark {
    switch (this) {
      case AppTheme.midnight:
        return true;
      case AppTheme.crystalFall:
        return false;
    }
  }
}
