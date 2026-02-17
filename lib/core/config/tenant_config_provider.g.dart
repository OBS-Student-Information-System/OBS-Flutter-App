// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tenant_config_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$tenantConfigHash() => r'd996ef8ed6d8eb64b1f9008f0e0de0df5042e6bb';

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
