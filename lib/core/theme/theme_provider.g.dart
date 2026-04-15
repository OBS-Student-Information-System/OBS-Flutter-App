// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'theme_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$appThemeHash() => r'5c2dd0032edd753edc4c459165daf4342abbbfb3';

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

/// App theme provider
/// Generates ThemeData from tenant configuration
///
/// Copied from [appTheme].
@ProviderFor(appTheme)
const appThemeProvider = AppThemeFamily();

/// App theme provider
/// Generates ThemeData from tenant configuration
///
/// Copied from [appTheme].
class AppThemeFamily extends Family<AsyncValue<ThemeData>> {
  /// App theme provider
  /// Generates ThemeData from tenant configuration
  ///
  /// Copied from [appTheme].
  const AppThemeFamily();

  /// App theme provider
  /// Generates ThemeData from tenant configuration
  ///
  /// Copied from [appTheme].
  AppThemeProvider call(
    Brightness brightness,
  ) {
    return AppThemeProvider(
      brightness,
    );
  }

  @override
  AppThemeProvider getProviderOverride(
    covariant AppThemeProvider provider,
  ) {
    return call(
      provider.brightness,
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
  String? get name => r'appThemeProvider';
}

/// App theme provider
/// Generates ThemeData from tenant configuration
///
/// Copied from [appTheme].
class AppThemeProvider extends FutureProvider<ThemeData> {
  /// App theme provider
  /// Generates ThemeData from tenant configuration
  ///
  /// Copied from [appTheme].
  AppThemeProvider(
    Brightness brightness,
  ) : this._internal(
          (ref) => appTheme(
            ref as AppThemeRef,
            brightness,
          ),
          from: appThemeProvider,
          name: r'appThemeProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$appThemeHash,
          dependencies: AppThemeFamily._dependencies,
          allTransitiveDependencies: AppThemeFamily._allTransitiveDependencies,
          brightness: brightness,
        );

  AppThemeProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.brightness,
  }) : super.internal();

  final Brightness brightness;

  @override
  Override overrideWith(
    FutureOr<ThemeData> Function(AppThemeRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: AppThemeProvider._internal(
        (ref) => create(ref as AppThemeRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        brightness: brightness,
      ),
    );
  }

  @override
  FutureProviderElement<ThemeData> createElement() {
    return _AppThemeProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is AppThemeProvider && other.brightness == brightness;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, brightness.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin AppThemeRef on FutureProviderRef<ThemeData> {
  /// The parameter `brightness` of this provider.
  Brightness get brightness;
}

class _AppThemeProviderElement extends FutureProviderElement<ThemeData>
    with AppThemeRef {
  _AppThemeProviderElement(super.provider);

  @override
  Brightness get brightness => (origin as AppThemeProvider).brightness;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
