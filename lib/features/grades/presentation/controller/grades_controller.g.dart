// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grades_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$availableTermsHash() => r'08375504874dc3bc89858d5aac0c9642bf5e899e';

/// See also [availableTerms].
@ProviderFor(availableTerms)
final availableTermsProvider =
    AutoDisposeFutureProvider<List<Map<String, String>>>.internal(
  availableTerms,
  name: r'availableTermsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$availableTermsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef AvailableTermsRef
    = AutoDisposeFutureProviderRef<List<Map<String, String>>>;
String _$selectedTermHash() => r'6078d64af66eb6336c4e5cb2a3f9f90d5bb33e4c';

/// See also [SelectedTerm].
@ProviderFor(SelectedTerm)
final selectedTermProvider =
    AutoDisposeNotifierProvider<SelectedTerm, String?>.internal(
  SelectedTerm.new,
  name: r'selectedTermProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$selectedTermHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SelectedTerm = AutoDisposeNotifier<String?>;
String _$gradesControllerHash() => r'5bcdd2f7d3c9da751b76a1a35d37324cc2914549';

/// See also [GradesController].
@ProviderFor(GradesController)
final gradesControllerProvider = AutoDisposeAsyncNotifierProvider<
    GradesController, List<GradeEntity>>.internal(
  GradesController.new,
  name: r'gradesControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$gradesControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$GradesController = AutoDisposeAsyncNotifier<List<GradeEntity>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
