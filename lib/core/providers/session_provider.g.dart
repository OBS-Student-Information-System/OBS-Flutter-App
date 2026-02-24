// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$sessionHash() => r'84c4353388c0f650925e75c69c7cfb70d06b5760';

/// Unifies session access for all feature modules without them needing to know
/// about Hive or the internal workings of the Auth layer.
///
/// Copied from [Session].
@ProviderFor(Session)
final sessionProvider =
    AsyncNotifierProvider<Session, Map<String, dynamic>?>.internal(
  Session.new,
  name: r'sessionProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$sessionHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Session = AsyncNotifier<Map<String, dynamic>?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
