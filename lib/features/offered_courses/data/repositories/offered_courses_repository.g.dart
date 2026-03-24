// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offered_courses_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$offeredCoursesRepositoryHash() =>
    r'7e5a664b37cb72e124c652d09070ff0bdac05f3d';

/// See also [offeredCoursesRepository].
@ProviderFor(offeredCoursesRepository)
final offeredCoursesRepositoryProvider =
    Provider<IOfferedCoursesRepository>.internal(
  offeredCoursesRepository,
  name: r'offeredCoursesRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$offeredCoursesRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef OfferedCoursesRepositoryRef = ProviderRef<IOfferedCoursesRepository>;
String _$offeredCoursesStreamHash() =>
    r'0bba2eef4252d7e66f6797096e36693c28108f3f';

/// See also [offeredCoursesStream].
@ProviderFor(offeredCoursesStream)
final offeredCoursesStreamProvider =
    AutoDisposeStreamProvider<List<OfferedCourseEntity>>.internal(
  offeredCoursesStream,
  name: r'offeredCoursesStreamProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$offeredCoursesStreamHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef OfferedCoursesStreamRef
    = AutoDisposeStreamProviderRef<List<OfferedCourseEntity>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
