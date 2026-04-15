import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../constants/storage_constants.dart';
import '../settings/theme_settings.dart';
import '../utils/app_logger.dart';

part 'theme_settings_provider.g.dart';

@Riverpod(keepAlive: true)
class ThemeSettingsController extends _$ThemeSettingsController {
  static const _boxName = StorageConstants.boxSettings;
  static const _key = StorageConstants.keyThemeSettings;

  @override
  ThemeSettings build() {
    final box = Hive.box(_boxName);
    final rawValue = box.get(_key) as String?;

    if (rawValue == null || rawValue.trim().isEmpty) {
      return const ThemeSettings();
    }

    try {
      final decoded = jsonDecode(rawValue);
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException(
          'Persisted theme settings payload is not a JSON object.',
        );
      }
      return ThemeSettings.fromJson(decoded);
    } catch (error, stackTrace) {
      AppLogger.e(
        LogTag.config,
        'Failed to parse theme settings from Hive. '
        'box=$_boxName key=$_key raw="$rawValue"',
        error: error,
        stackTrace: stackTrace,
      );
      return const ThemeSettings();
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    await _save(state.copyWith(themeMode: mode));
  }

  Future<void> setTextScaleFactor(double value) async {
    final normalized = value.clamp(0.8, 1.5).toDouble();
    await _save(state.copyWith(textScaleFactor: normalized));
  }

  Future<void> setDyslexicFont(bool enabled) async {
    await _save(state.copyWith(useDyslexicFont: enabled));
  }

  Future<void> setHighContrast(bool enabled) async {
    await _save(state.copyWith(highContrastEnabled: enabled));
  }

  Future<void> _save(ThemeSettings nextState) async {
    state = nextState;
    final box = Hive.box(_boxName);
    final payload = jsonEncode(nextState.toJson());
    await box.put(_key, payload);
  }
}
