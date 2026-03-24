// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offered_courses_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$filteredOfferedCoursesHash() =>
    r'92e0ca89706a1077f6aede5844b5c81e59fc537d';

/// See also [filteredOfferedCourses].
@ProviderFor(filteredOfferedCourses)
final filteredOfferedCoursesProvider =
    AutoDisposeProvider<AsyncValue<List<OfferedCourseEntity>>>.internal(
  filteredOfferedCourses,
  name: r'filteredOfferedCoursesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$filteredOfferedCoursesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef FilteredOfferedCoursesRef
    = AutoDisposeProviderRef<AsyncValue<List<OfferedCourseEntity>>>;
String _$offeredCoursesFilterHash() =>
    r'fa6a5fcace524dde471462c9ab742451389d5660';

/// See also [OfferedCoursesFilter].
@ProviderFor(OfferedCoursesFilter)
final offeredCoursesFilterProvider = AutoDisposeNotifierProvider<
    OfferedCoursesFilter, OfferedCoursesFilterState>.internal(
  OfferedCoursesFilter.new,
  name: r'offeredCoursesFilterProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$offeredCoursesFilterHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$OfferedCoursesFilter = AutoDisposeNotifier<OfferedCoursesFilterState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
