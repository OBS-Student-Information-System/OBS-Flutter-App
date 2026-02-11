import 'package:flutter/material.dart';
import 'color_utils.dart';
import 'theme_config.dart';

/// Theme generator implementing v2.0 slot-based fallback system
/// Converts tenant config into a complete Flutter ThemeData
class ThemeGenerator {
  final ThemeConfig config;

  const ThemeGenerator(this.config);

  /// Generate complete Flutter theme from config
  ThemeData generate({Brightness brightness = Brightness.light}) {
    final colorScheme = _generateColorScheme(brightness);

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      brightness: brightness,
      scaffoldBackgroundColor: colorScheme.surface,

      // Card theme
      cardTheme: CardThemeData(
        elevation: 0,
        color: brightness == Brightness.dark
            ? const Color(0xFF1F2937)
            : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(config.shapes.medium),
          side: BorderSide(
            color: brightness == Brightness.dark
                ? const Color(0xFF374151)
                : const Color(0xFFE5E7EB),
            width: 1,
          ),
        ),
      ),

      // Input decoration theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: brightness == Brightness.dark
            ? const Color(0xFF111827)
            : const Color(0xFFF9FAFB),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(config.shapes.medium),
          borderSide: BorderSide(
            color: brightness == Brightness.dark
                ? const Color(0xFF374151)
                : const Color(0xFFE5E7EB),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(config.shapes.medium),
          borderSide: BorderSide(
            color: brightness == Brightness.dark
                ? const Color(0xFF374151)
                : const Color(0xFFE5E7EB),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(config.shapes.medium),
          borderSide: BorderSide(
            color: colorScheme.secondary,
            width: 2,
          ),
        ),
        labelStyle: TextStyle(
          color: brightness == Brightness.dark
              ? const Color(0xFF9CA3AF)
              : const Color(0xFF6B7280),
        ),
        hintStyle: TextStyle(
          color: brightness == Brightness.dark
              ? const Color(0xFF6B7280)
              : const Color(0xFF9CA3AF),
        ),
      ),

      // Elevated button theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(config.shapes.medium),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          elevation: 0,
        ),
      ),

      // App bar theme
      appBarTheme: AppBarTheme(
        backgroundColor: brightness == Brightness.dark
            ? const Color(0xFF111827)
            : colorScheme.primary,
        foregroundColor: brightness == Brightness.dark
            ? const Color(0xFFF3F4F6)
            : colorScheme.onPrimary,
        elevation: 0,
      ),

      // Bottom navigation bar theme
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: colorScheme.surface,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: brightness == Brightness.dark
            ? const Color(0xFF9CA3AF)
            : const Color(0xFF6B7280),
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
    );
  }

  /// Generate color scheme with slot-based fallback system
  ColorScheme _generateColorScheme(Brightness brightness) {
    // 1. Parse primary color (REQUIRED)
    final primary = ColorUtils.hexToColor(config.palette.primary);
    final onPrimary = ColorUtils.getContrastColor(primary);

    // 2. Secondary: Use config or fallback to 30% lighter primary
    final secondary = config.palette.secondary != null
        ? ColorUtils.hexToColor(config.palette.secondary!)
        : ColorUtils.lighten(primary, 0.3);
    final onSecondary = ColorUtils.getContrastColor(secondary);

    // 3. Accent: Use config or fallback to complementary color
    final accent = config.palette.accent != null
        ? ColorUtils.hexToColor(config.palette.accent!)
        : ColorUtils.getComplementary(primary);
    // Tertiary is used for accent in Material 3
    final onTertiary = ColorUtils.getContrastColor(accent);

    // 4. Neutral/Surface colors
    final surface = brightness == Brightness.dark
        ? const Color(0xFF1F2937)
        : const Color(0xFFFFFFFF);
    final onSurface = brightness == Brightness.dark
        ? const Color(0xFFF3F4F6)
        : const Color(0xFF111827);

    // 5. Container colors
    final surfaceContainerHighest = brightness == Brightness.dark
        ? const Color(0xFF374151)
        : const Color(0xFFF0F2F5);

    // 6. Semantic states (fixed)
    const error = Color(0xFFEF4444); // clr_error
    const onError = Color(0xFFFFFFFF);

    // 7. Outline
    final outline = brightness == Brightness.dark
        ? const Color(0xFF4B5563)
        : const Color(0xFFE5E7EB);
    final outlineVariant = brightness == Brightness.dark
        ? const Color(0xFF374151)
        : const Color(0xFFF3F4F6);

    return ColorScheme(
      brightness: brightness,

      // Brand colors
      primary: primary,
      onPrimary: onPrimary,
      secondary: secondary,
      onSecondary: onSecondary,
      tertiary: accent, // Using tertiary for accent color
      onTertiary: onTertiary,

      // Surface colors
      surface: surface,
      onSurface: onSurface,
      surfaceContainerHighest: surfaceContainerHighest,

      // Error states
      error: error,
      onError: onError,

      // Outline/borders
      outline: outline,
      outlineVariant: outlineVariant,
    );
  }
}

/// Extension to access custom theme colors
extension AppThemeExtension on ColorScheme {
  /// Neutral/gray color from config (or default)
  Color get neutral => const Color(0xFF6B7280);

  /// Special color (gold) for high grades, achievements
  Color get special => const Color(0xFFFFD700);

  /// Success color (fixed green)
  Color get success => const Color(0xFF10B981);

  /// Warning color (fixed yellow)
  Color get warning => const Color(0xFFF59E0B);

  /// Disabled text color
  Color get textDisabled => const Color(0xFFD1D5DB);

  /// Secondary text color
  Color get textSecondary => const Color(0xFF6B7280);
}
