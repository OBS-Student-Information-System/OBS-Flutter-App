// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'theme_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ThemeSettingsImpl _$$ThemeSettingsImplFromJson(Map<String, dynamic> json) =>
    _$ThemeSettingsImpl(
      themeMode: json['themeMode'] == null
          ? ThemeMode.system
          : const ThemeModeConverter().fromJson(json['themeMode'] as String),
      textScaleFactor: (json['textScaleFactor'] as num?)?.toDouble() ?? 1.0,
      useDyslexicFont: json['useDyslexicFont'] as bool? ?? false,
      highContrastEnabled: json['highContrastEnabled'] as bool? ?? false,
    );

Map<String, dynamic> _$$ThemeSettingsImplToJson(_$ThemeSettingsImpl instance) =>
    <String, dynamic>{
      'themeMode': const ThemeModeConverter().toJson(instance.themeMode),
      'textScaleFactor': instance.textScaleFactor,
      'useDyslexicFont': instance.useDyslexicFont,
      'highContrastEnabled': instance.highContrastEnabled,
    };
