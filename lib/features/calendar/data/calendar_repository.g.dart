// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calendar_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$academicCalendarHash() => r'50e6a5db9734c97f5a275dbd33a6c71b51d29cfe';

/// See also [academicCalendar].
@ProviderFor(academicCalendar)
final academicCalendarProvider = FutureProvider<List<CalendarEntity>>.internal(
  academicCalendar,
  name: r'academicCalendarProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$academicCalendarHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef AcademicCalendarRef = FutureProviderRef<List<CalendarEntity>>;
String _$calendarRepositoryHash() =>
    r'6e66f945775a4923e858b7693e672023d4f76978';

/// See also [calendarRepository].
@ProviderFor(calendarRepository)
final calendarRepositoryProvider = Provider<ICalendarRepository>.internal(
  calendarRepository,
  name: r'calendarRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$calendarRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef CalendarRepositoryRef = ProviderRef<ICalendarRepository>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
