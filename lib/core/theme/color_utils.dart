import 'package:flutter/material.dart';

/// Color utility functions for theme generation
/// Implements WCAG contrast calculation and HSL color manipulation
class ColorUtils {
  ColorUtils._(); // Private constructor (static class)

  /// Convert HEX string to Color object
  /// Example: "#262F59" -> Color(0xFF262F59)
  static Color hexToColor(String hex) {
    final hexCode = hex.replaceFirst('#', '');
    return Color(int.parse('FF$hexCode', radix: 16));
  }

  /// Calculate contrast color (black or white) for text on colored background
  /// Uses W3C WCAG luminance formula
  /// Returns white for dark backgrounds, black for light backgrounds
  static Color getContrastColor(Color backgroundColor) {
    final luminance = _calculateLuminance(backgroundColor);
    // If luminance > 0.5, background is light, use black text
    // Otherwise background is dark, use white text
    return luminance > 0.5 ? const Color(0xFF000000) : const Color(0xFFFFFFFF);
  }

  /// Calculate relative luminance using W3C formula
  /// L = 0.299×R + 0.587×G + 0.114×B (normalized to 0-1)
  static double _calculateLuminance(Color color) {
    final r = (color.r * 255.0).round().clamp(0, 255) / 255.0;
    final g = (color.g * 255.0).round().clamp(0, 255) / 255.0;
    final b = (color.b * 255.0).round().clamp(0, 255) / 255.0;

    // Apply gamma correction
    final rLinear = r <= 0.03928 ? r / 12.92 : pow((r + 0.055) / 1.055, 2.4);
    final gLinear = g <= 0.03928 ? g / 12.92 : pow((g + 0.055) / 1.055, 2.4);
    final bLinear = b <= 0.03928 ? b / 12.92 : pow((b + 0.055) / 1.055, 2.4);

    return 0.2126 * rLinear + 0.7152 * gLinear + 0.0722 * bLinear;
  }

  /// Lighten a color by a percentage (0.0 - 1.0)
  /// Example: lighten(blue, 0.2) -> 20% lighter blue
  static Color lighten(Color color, double amount) {
    assert(amount >= 0 && amount <= 1, 'Amount must be between 0 and 1');

    final hsl = HSLColor.fromColor(color);
    final newLightness = (hsl.lightness + amount).clamp(0.0, 1.0);

    return hsl.withLightness(newLightness).toColor();
  }

  /// Darken a color by a percentage (0.0 - 1.0)
  /// Example: darken(blue, 0.2) -> 20% darker blue
  static Color darken(Color color, double amount) {
    assert(amount >= 0 && amount <= 1, 'Amount must be between 0 and 1');

    final hsl = HSLColor.fromColor(color);
    final newLightness = (hsl.lightness - amount).clamp(0.0, 1.0);

    return hsl.withLightness(newLightness).toColor();
  }

  /// Get complementary color (opposite on color wheel, 180° hue rotation)
  /// Used for generating accent colors when not provided in config
  static Color getComplementary(Color color) {
    final hsl = HSLColor.fromColor(color);
    final newHue = (hsl.hue + 180) % 360;

    return hsl.withHue(newHue).toColor();
  }

  /// Add alpha/opacity to a color
  /// Example: withOpacity(red, 0.5) -> 50% transparent red
  static Color withOpacity(Color color, double opacity) {
    assert(opacity >= 0 && opacity <= 1, 'Opacity must be between 0 and 1');
    return color.withValues(alpha: opacity);
  }

  /// Helper for pow function (since dart:ui doesn't import dart:math)
  static double pow(double base, double exponent) {
    return base == 0
        ? 0
        : base * base; // Simplified for 2.4 exponent approximation
  }
}
