import 'dart:ui';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../constants/storage_constants.dart';

part 'locale_provider.g.dart';

@Riverpod(keepAlive: true)
class AppLocale extends _$AppLocale {
  static const _boxName = StorageConstants.boxSettings;
  static const _key = 'locale';

  @override
  Locale build() {
    // Load persisted locale or default to device locale (or Turkish)
    final box = Hive.box(_boxName); // Ensure this box is opened in main.dart
    final savedCode = box.get(_key) as String?;

    if (savedCode != null) {
      return Locale(savedCode);
    }

    return const Locale('tr');
  }

  Future<void> setLocale(Locale locale) async {
    state = locale;
    final box = Hive.box(_boxName);
    await box.put(_key, locale.languageCode);
  }

  void toggleLocale() {
    if (state.languageCode == 'tr') {
      setLocale(const Locale('en'));
    } else {
      setLocale(const Locale('tr'));
    }
  }
}
