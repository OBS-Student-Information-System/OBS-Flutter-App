import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../providers/theme_settings_provider.dart';
import '../utils/app_logger.dart';
import '../config/tenant_config_provider.dart';
import 'theme_generator.dart';

part 'theme_provider.g.dart';

/// App theme provider
/// Generates ThemeData from tenant configuration
@Riverpod(keepAlive: true)
Future<ThemeData> appTheme(AppThemeRef ref, Brightness brightness) async {
  final settings = ref.watch(themeSettingsControllerProvider);
  final config = await ref.watch(tenantConfigProvider.future);

  try {
    final generator = ThemeGenerator(
      config.themeConfig,
      highContrastEnabled: settings.highContrastEnabled,
      useDyslexicFont: settings.useDyslexicFont,
    );
    return generator.generate(brightness: brightness);
  } catch (error, stackTrace) {
    AppLogger.f(
      LogTag.config,
      'Theme generation failed. '
      'brightness=${brightness.name}, '
      'tenantPrimary=${config.themeConfig.palette.primary}, '
      'highContrast=${settings.highContrastEnabled}, '
      'textScale=${settings.textScaleFactor}, '
      'dyslexicFont=${settings.useDyslexicFont}',
      error: error,
      stackTrace: stackTrace,
    );
    rethrow;
  }
}
