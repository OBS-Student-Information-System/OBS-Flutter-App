// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enrolled_courses_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$enrolledCoursesRepositoryHash() =>
    r'157cb8e7f7ab9e8768babcbd28ef260e13e4f78b';

/// See also [enrolledCoursesRepository].
@ProviderFor(enrolledCoursesRepository)
final enrolledCoursesRepositoryProvider =
    Provider<IEnrolledCoursesRepository>.internal(
  enrolledCoursesRepository,
  name: r'enrolledCoursesRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$enrolledCoursesRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef EnrolledCoursesRepositoryRef = ProviderRef<IEnrolledCoursesRepository>;
String _$enrolledCoursesStreamHash() =>
    r'b3b0b25d2eab9c51dc99317fc4143756641c807a';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// SWR stream provider: cache first, then network.
///
/// Copied from [enrolledCoursesStream].
@ProviderFor(enrolledCoursesStream)
const enrolledCoursesStreamProvider = EnrolledCoursesStreamFamily();

/// SWR stream provider: cache first, then network.
///
/// Copied from [enrolledCoursesStream].
class EnrolledCoursesStreamFamily
    extends Family<AsyncValue<List<EnrolledCourseEntity>>> {
  /// SWR stream provider: cache first, then network.
  ///
  /// Copied from [enrolledCoursesStream].
  const EnrolledCoursesStreamFamily();

  /// SWR stream provider: cache first, then network.
  ///
  /// Copied from [enrolledCoursesStream].
  EnrolledCoursesStreamProvider call({
    String? termId,
  }) {
    return EnrolledCoursesStreamProvider(
      termId: termId,
    );
  }

  @override
  EnrolledCoursesStreamProvider getProviderOverride(
    covariant EnrolledCoursesStreamProvider provider,
  ) {
    return call(
      termId: provider.termId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'enrolledCoursesStreamProvider';
}

/// SWR stream provider: cache first, then network.
///
/// Copied from [enrolledCoursesStream].
class EnrolledCoursesStreamProvider
    extends AutoDisposeStreamProvider<List<EnrolledCourseEntity>> {
  /// SWR stream provider: cache first, then network.
  ///
  /// Copied from [enrolledCoursesStream].
  EnrolledCoursesStreamProvider({
    String? termId,
  }) : this._internal(
          (ref) => enrolledCoursesStream(
            ref as EnrolledCoursesStreamRef,
            termId: termId,
          ),
          from: enrolledCoursesStreamProvider,
          name: r'enrolledCoursesStreamProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$enrolledCoursesStreamHash,
          dependencies: EnrolledCoursesStreamFamily._dependencies,
          allTransitiveDependencies:
              EnrolledCoursesStreamFamily._allTransitiveDependencies,
          termId: termId,
        );

  EnrolledCoursesStreamProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.termId,
  }) : super.internal();

  final String? termId;

  @override
  Override overrideWith(
    Stream<List<EnrolledCourseEntity>> Function(
            EnrolledCoursesStreamRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: EnrolledCoursesStreamProvider._internal(
        (ref) => create(ref as EnrolledCoursesStreamRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        termId: termId,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<List<EnrolledCourseEntity>> createElement() {
    return _EnrolledCoursesStreamProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is EnrolledCoursesStreamProvider && other.termId == termId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, termId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin EnrolledCoursesStreamRef
    on AutoDisposeStreamProviderRef<List<EnrolledCourseEntity>> {
  /// The parameter `termId` of this provider.
  String? get termId;
}

class _EnrolledCoursesStreamProviderElement
    extends AutoDisposeStreamProviderElement<List<EnrolledCourseEntity>>
    with EnrolledCoursesStreamRef {
  _EnrolledCoursesStreamProviderElement(super.provider);

  @override
  String? get termId => (origin as EnrolledCoursesStreamProvider).termId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
