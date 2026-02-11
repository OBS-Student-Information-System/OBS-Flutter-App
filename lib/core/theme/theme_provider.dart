import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../config/tenant_config_provider.dart';
import 'theme_generator.dart';

part 'theme_provider.g.dart';

/// App theme provider
/// Generates ThemeData from tenant configuration
@Riverpod(keepAlive: true)
Future<ThemeData> appTheme(AppThemeRef ref, Brightness brightness) async {
  // Load tenant config
  final config = await ref.watch(tenantConfigProvider.future);

  // Generate theme from config
  final generator = ThemeGenerator(config.themeConfig);
  return generator.generate(brightness: brightness);
}
