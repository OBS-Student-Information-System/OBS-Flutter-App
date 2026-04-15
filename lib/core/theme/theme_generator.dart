import 'package:flutter/material.dart';
import 'color_utils.dart';
import 'theme_config.dart';

/// Theme generator implementing v2.0 slot-based fallback system
/// Converts tenant config into a complete Flutter ThemeData
class ThemeGenerator {
  final ThemeConfig config;
  final bool highContrastEnabled;
  final bool useDyslexicFont;

  const ThemeGenerator(
    this.config, {
    this.highContrastEnabled = false,
    this.useDyslexicFont = false,
  });

  /// Generate complete Flutter theme from config
  ThemeData generate({Brightness brightness = Brightness.light}) {
    final isDark = brightness == Brightness.dark;
    final isHighContrastDark = isDark && highContrastEnabled;
    final colorScheme = _generateColorScheme(brightness);
    final backgroundColor = _resolveBackgroundColor(isHighContrastDark, isDark);
    final borderColor = _resolveBorderColor(isHighContrastDark, isDark);
    final baseTheme = ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      brightness: brightness,
      fontFamily: useDyslexicFont ? 'OpenDyslexic' : null,
    );
    return baseTheme.copyWith(
      scaffoldBackgroundColor: backgroundColor,
      canvasColor: colorScheme.surface,
      cardColor: colorScheme.surface,
      dividerTheme: DividerThemeData(
        color: borderColor,
        thickness: isHighContrastDark ? 2 : 1,
      ),
      dropdownMenuTheme: DropdownMenuThemeData(
        menuStyle: MenuStyle(
          backgroundColor: WidgetStatePropertyAll<Color>(colorScheme.surface),
          side: WidgetStatePropertyAll<BorderSide>(
            BorderSide(
              color: borderColor,
              width: isHighContrastDark ? 2 : 1,
            ),
          ),
        ),
        textStyle: TextStyle(color: colorScheme.onSurface),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(config.shapes.medium),
          side: BorderSide(
            color: borderColor,
            width: isHighContrastDark ? 2 : 1,
          ),
        ),
        textStyle: TextStyle(color: colorScheme.onSurface),
      ),
      menuTheme: MenuThemeData(
        style: MenuStyle(
          backgroundColor: WidgetStatePropertyAll<Color>(colorScheme.surface),
          side: WidgetStatePropertyAll<BorderSide>(
            BorderSide(
              color: borderColor,
              width: isHighContrastDark ? 2 : 1,
            ),
          ),
          shape: WidgetStatePropertyAll<OutlinedBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(config.shapes.medium),
            ),
          ),
        ),
      ),

      // Card theme
      cardTheme: CardThemeData(
        elevation: 0,
        color: colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(config.shapes.medium),
          side: BorderSide(
            color: borderColor,
            width: isHighContrastDark ? 2 : 1,
          ),
        ),
      ),

      // Input decoration theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(config.shapes.medium),
          borderSide: BorderSide(
            color: borderColor,
            width: isHighContrastDark ? 2 : 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(config.shapes.medium),
          borderSide: BorderSide(
            color: borderColor,
            width: isHighContrastDark ? 2 : 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(config.shapes.medium),
          borderSide: BorderSide(
            color: isHighContrastDark ? const Color(0xFFFFFFFF) : colorScheme.primary,
            width: 2,
          ),
        ),
        labelStyle: TextStyle(
          color: isDark ? const Color(0xFF9E9E9E) : const Color(0xFF6B7280),
        ),
        hintStyle: TextStyle(
          color: isDark ? const Color(0xFF9E9E9E) : const Color(0xFF9CA3AF),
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
        backgroundColor: isDark ? colorScheme.surface : colorScheme.primary,
        foregroundColor: isDark ? colorScheme.onSurface : colorScheme.onPrimary,
        elevation: 0,
      ),

      // Bottom navigation bar theme
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: colorScheme.surface,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor:
            isDark ? const Color(0xFF9E9E9E) : const Color(0xFF6B7280),
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          side: BorderSide(
            color: borderColor,
            width: isHighContrastDark ? 2 : 1,
          ),
          foregroundColor: colorScheme.onSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(config.shapes.medium),
          ),
        ),
      ),

      expansionTileTheme: ExpansionTileThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(config.shapes.medium),
          side: BorderSide(
            color: borderColor,
            width: isHighContrastDark ? 2 : 1,
          ),
        ),
        collapsedShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(config.shapes.medium),
          side: BorderSide(
            color: borderColor,
            width: isHighContrastDark ? 2 : 1,
          ),
        ),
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
          ? const Color(0xFF9E9E9E)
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
      textSecondary: brightness == Brightness.dark
          ? const Color(0xFF9E9E9E)
          : neutral,
    );
  }

  /// Generate color scheme with slot-based fallback system
  ColorScheme _generateColorScheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final isHighContrastDark = isDark && highContrastEnabled;

    // 1. Parse primary color (REQUIRED)
    final rawPrimary = ColorUtils.hexToColor(config.palette.primary);
    final primary = isDark ? _adjustPrimaryForDark(rawPrimary) : rawPrimary;
    final onPrimary = ColorUtils.getContrastColor(primary);

    // 2. Secondary: Use config or fallback to 30% lighter primary
    final secondarySeed = config.palette.secondary != null
        ? ColorUtils.hexToColor(config.palette.secondary!)
        : ColorUtils.lighten(primary, 0.3);
    final secondary =
        isDark ? _adjustPrimaryForDark(secondarySeed) : secondarySeed;
    final onSecondary = ColorUtils.getContrastColor(secondary);

    // 3. Accent: Use config or fallback to complementary color
    final accentSeed = config.palette.accent != null
        ? ColorUtils.hexToColor(config.palette.accent!)
        : ColorUtils.getComplementary(primary);
    final accent = isDark ? _adjustPrimaryForDark(accentSeed) : accentSeed;
    // Tertiary is used for accent in Material 3
    final onTertiary = ColorUtils.getContrastColor(accent);

    // 4. Neutral/Surface colors
    final surface = isHighContrastDark
        ? const Color(0xFF000000)
        : isDark
            ? const Color(0xFF1E1E1E)
        : const Color(0xFFFFFFFF);
    final onSurface = isHighContrastDark
        ? const Color(0xFFFFFFFF)
        : isDark
            ? const Color(0xFFE0E0E0)
        : const Color(0xFF111827);

    // 5. Container colors
    final surfaceContainerHighest = isHighContrastDark
        ? const Color(0xFF000000)
        : isDark
            ? const Color(0xFF2A2A2A)
        : const Color(0xFFF0F2F5);

    // 6. Semantic states (fixed)
    const error = Color(0xFFEF4444); // clr_error
    const onError = Color(0xFFFFFFFF);

    // 7. Outline
    final outline = isHighContrastDark
        ? const Color(0xFFFFFFFF)
        : isDark
            ? const Color(0xFF3A3A3A)
        : const Color(0xFFE5E7EB);
    final outlineVariant = isHighContrastDark
        ? const Color(0xFFFFFFFF)
        : isDark
            ? const Color(0xFF2A2A2A)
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

  Color _resolveBackgroundColor(bool isHighContrastDark, bool isDark) {
    if (isHighContrastDark) {
      return const Color(0xFF000000);
    }
    if (isDark) {
      return const Color(0xFF121212);
    }
    return const Color(0xFFF3F4F6);
  }

  Color _resolveBorderColor(bool isHighContrastDark, bool isDark) {
    if (isHighContrastDark) {
      return const Color(0xFFFFFFFF);
    }
    if (isDark) {
      return const Color(0xFF2F2F2F);
    }
    return const Color(0xFFE5E7EB);
  }

  Color _adjustPrimaryForDark(Color primary) {
    final hsl = HSLColor.fromColor(primary);
    final desaturated = (hsl.saturation * 0.70).clamp(0.18, 0.72);
    final liftedLightness = (hsl.lightness + 0.10).clamp(0.40, 0.72);
    final finalLightness = highContrastEnabled
        ? (liftedLightness + 0.05).clamp(0.45, 0.80)
        : liftedLightness;

    return hsl
        .withSaturation(desaturated.toDouble())
        .withLightness(finalLightness.toDouble())
        .toColor();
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
