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

      // Register custom color extension
      extensions: [
        _generateAppColors(brightness),
      ],
    );
  }

  /// Generate AppColors extension based on config
  AppColors _generateAppColors(Brightness brightness) {
    // Helper to get color from config or fallback
    Color getColor(String? hex, Color fallback) {
      if (hex != null) return ColorUtils.hexToColor(hex);
      return fallback;
    }

    final neutral = getColor(
      config.palette.neutral,
      brightness == Brightness.dark
          ? const Color(0xFF9CA3AF)
          : const Color(0xFF6B7280),
    );

    final special = getColor(
      config.palette.special,
      const Color(0xFFFFD700), // Gold
    );

    return AppColors(
      neutral: neutral,
      special: special,
      success: const Color(0xFF10B981), // Fixed success color
      warning: const Color(0xFFF59E0B), // Fixed warning color
      textDisabled: const Color(0xFFD1D5DB),
      textSecondary: neutral,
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

/// Custom Theme Extension for semantic colors
@immutable
class AppColors extends ThemeExtension<AppColors> {
  final Color neutral;
  final Color special;
  final Color success;
  final Color warning;
  final Color textDisabled;
  final Color textSecondary;

  const AppColors({
    required this.neutral,
    required this.special,
    required this.success,
    required this.warning,
    required this.textDisabled,
    required this.textSecondary,
  });

  @override
  ThemeExtension<AppColors> copyWith({
    Color? neutral,
    Color? special,
    Color? success,
    Color? warning,
    Color? textDisabled,
    Color? textSecondary,
  }) {
    return AppColors(
      neutral: neutral ?? this.neutral,
      special: special ?? this.special,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      textDisabled: textDisabled ?? this.textDisabled,
      textSecondary: textSecondary ?? this.textSecondary,
    );
  }

  @override
  ThemeExtension<AppColors> lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) {
      return this;
    }
    return AppColors(
      neutral: Color.lerp(neutral, other.neutral, t)!,
      special: Color.lerp(special, other.special, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      textDisabled: Color.lerp(textDisabled, other.textDisabled, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
    );
  }
}

/// Helper extension to access AppColors easily
extension AppThemeExtension on ThemeData {
  AppColors get appColors =>
      extension<AppColors>() ??
      const AppColors(
        neutral: Color(0xFF6B7280),
        special: Color(0xFFFFD700),
        success: Color(0xFF10B981),
        warning: Color(0xFFF59E0B),
        textDisabled: Color(0xFFD1D5DB),
        textSecondary: Color(0xFF6B7280),
      );
}
