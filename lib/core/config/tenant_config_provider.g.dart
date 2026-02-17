// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tenant_config_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$tenantConfigHash() => r'1d0e0bb5b7b5e2ea5e38b1b0d0959cbdbbb1516f';

/// Riverpod provider for tenant configuration
/// Loads config from bundled asset (build-time configuration)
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
