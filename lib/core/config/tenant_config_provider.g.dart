// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tenant_config_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$tenantConfigHash() => r'47f50a2ac65d2dec8f447c77edb552afb2e61023';

/// Riverpod provider for tenant configuration.
/// Loads config from bundled asset (build-time configuration).
/// Fails fast if config cannot be loaded — no silent fallback.
///
/// Copied from [tenantConfig].
@ProviderFor(tenantConfig)
final tenantConfigProvider = FutureProvider<TenantConfig>.internal(
  tenantConfig,
  name: r'tenantConfigProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$tenantConfigHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef TenantConfigRef = FutureProviderRef<TenantConfig>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
