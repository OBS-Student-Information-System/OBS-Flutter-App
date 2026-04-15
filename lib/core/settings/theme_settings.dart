import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'theme_settings.freezed.dart';
part 'theme_settings.g.dart';

class ThemeModeConverter implements JsonConverter<ThemeMode, String> {
  const ThemeModeConverter();

  @override
  ThemeMode fromJson(String json) {
    return ThemeMode.values.firstWhere(
      (mode) => mode.name == json,
      orElse: () => ThemeMode.system,
    );
  }

  @override
  String toJson(ThemeMode object) => object.name;
}

@freezed
class ThemeSettings with _$ThemeSettings {
  const factory ThemeSettings({
    @ThemeModeConverter()
    @Default(ThemeMode.system)
    ThemeMode themeMode,
    @Default(1.0) double textScaleFactor,
    @Default(false) bool useDyslexicFont,
    @Default(false) bool highContrastEnabled,
  }) = _ThemeSettings;

  factory ThemeSettings.fromJson(Map<String, dynamic> json) =>
      _$ThemeSettingsFromJson(json);
}
