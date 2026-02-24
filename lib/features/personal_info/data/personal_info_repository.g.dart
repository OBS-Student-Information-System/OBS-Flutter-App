// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'personal_info_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$personalInfoRepositoryHash() =>
    r'ea206d9322461c5b0ed1482ecd5f605efd42f8e9';

/// See also [personalInfoRepository].
@ProviderFor(personalInfoRepository)
final personalInfoRepositoryProvider =
    Provider<PersonalInfoRepository>.internal(
  personalInfoRepository,
  name: r'personalInfoRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$personalInfoRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef PersonalInfoRepositoryRef = ProviderRef<PersonalInfoRepository>;
String _$personalInfoHash() => r'2061d74bbc0ab5cd7c24be833efc414225b62df9';

/// See also [personalInfo].
@ProviderFor(personalInfo)
final personalInfoProvider =
    AutoDisposeStreamProvider<PersonalInfoModel>.internal(
  personalInfo,
  name: r'personalInfoProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$personalInfoHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef PersonalInfoRef = AutoDisposeStreamProviderRef<PersonalInfoModel>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
