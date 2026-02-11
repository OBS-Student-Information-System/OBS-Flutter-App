// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calendar_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$academicCalendarHash() => r'01ffba58f1d9c9b44dd05bd7b1e17e0b0c260e59';

/// See also [academicCalendar].
@ProviderFor(academicCalendar)
final academicCalendarProvider = FutureProvider<List<CalendarEntry>>.internal(
  academicCalendar,
  name: r'academicCalendarProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$academicCalendarHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef AcademicCalendarRef = FutureProviderRef<List<CalendarEntry>>;
String _$calendarRepositoryHash() =>
    r'4aa2f2dd925652f20b7137a3ac8d7b9d3431f426';

/// See also [calendarRepository].
@ProviderFor(calendarRepository)
final calendarRepositoryProvider = Provider<CalendarRepository>.internal(
  calendarRepository,
  name: r'calendarRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$calendarRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef CalendarRepositoryRef = ProviderRef<CalendarRepository>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
