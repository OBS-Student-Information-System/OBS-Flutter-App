import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../theme/theme_config.dart';

part 'tenant_config_provider.g.dart';

/// Complete tenant configuration model from OBS-Configs JSON
class TenantConfig {
  final String tenantId;
  final String version;
  final InstitutionInfo institution;
  final BrandingAssets branding;
  final ThemeConfig themeConfig;
  final Map<String, ModuleConfig> modules;
  final Map<String, dynamic>? scraper; // Optional for Phase 1
  final Map<String, bool>? features;

  const TenantConfig({
    required this.tenantId,
    required this.version,
    required this.institution,
    required this.branding,
    required this.themeConfig,
    required this.modules,
    this.scraper,
    this.features,
  });

  factory TenantConfig.fromJson(Map<String, dynamic> json) {
    return TenantConfig(
      tenantId: json['tenant_id'] as String,
      version: json['version'] as String? ?? '1.0',
      institution: InstitutionInfo.fromJson(
        json['institution'] as Map<String, dynamic>,
      ),
      branding: BrandingAssets.fromJson(
        json['branding'] as Map<String, dynamic>,
      ),
      themeConfig: ThemeConfig.fromJson(
        json['theme_config'] as Map<String, dynamic>,
      ),
      modules: (json['modules'] as Map<String, dynamic>).map(
        (key, value) => MapEntry(
          key,
          ModuleConfig.fromJson(value as Map<String, dynamic>),
        ),
      ),
      scraper: json['scraper'] as Map<String, dynamic>?,
      features: json['features'] != null
          ? Map<String, bool>.from(json['features'] as Map<String, dynamic>)
          : null,
    );
  }
}

/// Institution information
class InstitutionInfo {
  final String nameFull;
  final String nameShort;
  final String obsBaseUrl;

  const InstitutionInfo({
    required this.nameFull,
    required this.nameShort,
    required this.obsBaseUrl,
  });

  factory InstitutionInfo.fromJson(Map<String, dynamic> json) {
    return InstitutionInfo(
      nameFull: json['name_full'] as String,
      nameShort: json['name_short'] as String,
      obsBaseUrl: json['obs_base_url'] as String,
    );
  }
}

/// Branding assets (logo paths)
class BrandingAssets {
  final Map<String, String> assets;

  const BrandingAssets({required this.assets});

  factory BrandingAssets.fromJson(Map<String, dynamic> json) {
    return BrandingAssets(
      assets: Map<String, String>.from(
        json['assets'] as Map<String, dynamic>,
      ),
    );
  }

  String? get logoSquare => assets['logo_square'];
  String? get logoHorizontal => assets['logo_horizontal'];
  String? get logoVertical => assets['logo_vertical'];
  String? get logoCircle => assets['logo_circle'];
}

/// Module configuration (feature flags + settings)
class ModuleConfig {
  final bool enabled;
  final Map<String, dynamic> settings;

  const ModuleConfig({
    required this.enabled,
    this.settings = const {},
  });

  factory ModuleConfig.fromJson(Map<String, dynamic> json) {
    final enabled = json['enabled'] as bool? ?? false;
    final settings = Map<String, dynamic>.from(json)..remove('enabled');

    return ModuleConfig(
      enabled: enabled,
      settings: settings,
    );
  }

  // Helper getters for common settings
  bool getSetting(String key, {bool defaultValue = false}) {
    return settings[key] as bool? ?? defaultValue;
  }
}

/// Riverpod provider for tenant configuration
/// Loads config from bundled asset (build-time configuration)
@Riverpod(keepAlive: true)
Future<TenantConfig> tenantConfig(TenantConfigRef ref) async {
  print("### TENANT_CONFIG: Loading 'assets/config/tenant.json'...");
  try {
    // Read tenant.json from assets (copied during build) with timeout
    final jsonString = await rootBundle
        .loadString('assets/config/tenant.json')
        .timeout(const Duration(seconds: 2));

    print("### TENANT_CONFIG: File loaded. Decoding JSON...");
    final json = jsonDecode(jsonString) as Map<String, dynamic>;
    print("### TENANT_CONFIG: JSON Decoded. Returning Config.");
    return TenantConfig.fromJson(json);
  } catch (e) {
    print("### TENANT_CONFIG_ERROR: $e. Using Fallback Config.");
    // Fallback Config (Turgut Ozal)
    return TenantConfig(
      tenantId: 'ozal',
      version: '1.0',
      institution: const InstitutionInfo(
        nameFull: 'Malatya Turgut Özal Üniversitesi',
        nameShort: 'MTÜ',
        obsBaseUrl: 'https://obs.ozal.edu.tr/oibs/std/',
      ),
      branding: const BrandingAssets(assets: {}),
      themeConfig: const ThemeConfig(
        mode: 'light',
        palette: ColorPalette(
          primary: '#D32F2F', // MTU Red
        ),
        shapes: ShapeConfig(radiusBase: 8),
      ),
      modules: {
        'grades': const ModuleConfig(enabled: true),
        'schedule': const ModuleConfig(enabled: true),
        'food': const ModuleConfig(enabled: true),
      },
    );
  }
}
