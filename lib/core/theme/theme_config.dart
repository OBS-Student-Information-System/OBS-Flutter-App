/// Theme configuration model matching OBS-Configs tenant JSON schema
class ThemeConfig {
  final String mode; // "light" or "dark"
  final ColorPalette palette;
  final ShapeConfig shapes;

  const ThemeConfig({
    required this.mode,
    required this.palette,
    required this.shapes,
  });

  factory ThemeConfig.fromJson(Map<String, dynamic> json) {
    return ThemeConfig(
      mode: json['mode'] as String? ?? 'light',
      palette: ColorPalette.fromJson(json['palette'] as Map<String, dynamic>),
      shapes: ShapeConfig.fromJson(json['shapes'] as Map<String, dynamic>),
    );
  }
}

/// Color palette from config (5-color system)
class ColorPalette {
  final String primary; // REQUIRED
  final String? secondary; // Optional - will be generated if null
  final String? accent; // Optional - will be generated if null
  final String? neutral; // Optional - default gray
  final String? special; // Optional - default gold

  const ColorPalette({
    required this.primary,
    this.secondary,
    this.accent,
    this.neutral,
    this.special,
  });

  factory ColorPalette.fromJson(Map<String, dynamic> json) {
    return ColorPalette(
      primary: json['primary'] as String,
      secondary: json['secondary'] as String?,
      accent: json['accent'] as String?,
      neutral: json['neutral'] as String?,
      special: json['special'] as String?,
    );
  }
}

/// Shape configuration (border radius system)
class ShapeConfig {
  final int radiusBase; // Base border radius in pixels

  const ShapeConfig({
    required this.radiusBase,
  });

  factory ShapeConfig.fromJson(Map<String, dynamic> json) {
    return ShapeConfig(
      radiusBase: json['radius_base'] as int? ?? 12,
    );
  }

  // Derived radii based on base
  double get small => radiusBase * 0.5; // 6px if base is 12
  double get medium => radiusBase.toDouble(); // 12px
  double get large => radiusBase * 1.5; // 18px
  double get extraLarge => radiusBase * 2.0; // 24px
}
