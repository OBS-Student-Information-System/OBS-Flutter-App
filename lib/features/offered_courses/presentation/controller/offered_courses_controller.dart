import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/offered_courses_repository.dart';
import '../../domain/entities/offered_course_entity.dart';

part 'offered_courses_controller.g.dart';

enum OfferedClassFilter {
  all,
  class1,
  class2,
  class3,
  class4,
}

class OfferedCoursesFilterState {
  final String searchQuery;
  final String debouncedQuery;
  final OfferedClassFilter classFilter;

  const OfferedCoursesFilterState({
    required this.searchQuery,
    required this.debouncedQuery,
    required this.classFilter,
  });

  const OfferedCoursesFilterState.initial()
      : searchQuery = '',
        debouncedQuery = '',
        classFilter = OfferedClassFilter.all;

  OfferedCoursesFilterState copyWith({
    String? searchQuery,
    String? debouncedQuery,
    OfferedClassFilter? classFilter,
  }) {
    return OfferedCoursesFilterState(
      searchQuery: searchQuery ?? this.searchQuery,
      debouncedQuery: debouncedQuery ?? this.debouncedQuery,
      classFilter: classFilter ?? this.classFilter,
    );
  }
}

@riverpod
class OfferedCoursesFilter extends _$OfferedCoursesFilter {
  Timer? _debounce;

  @override
  OfferedCoursesFilterState build() {
    ref.onDispose(() {
      _debounce?.cancel();
    });
    return const OfferedCoursesFilterState.initial();
  }

  void setSearchQuery(String value) {
    state = state.copyWith(searchQuery: value);
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      state = state.copyWith(debouncedQuery: value.trim().toLowerCase());
    });
  }

  void clearSearch() {
    _debounce?.cancel();
    state = state.copyWith(searchQuery: '', debouncedQuery: '');
  }

  void setClassFilter(OfferedClassFilter filter) {
    state = state.copyWith(classFilter: filter);
  }
}

@riverpod
AsyncValue<List<OfferedCourseEntity>> filteredOfferedCourses(
  FilteredOfferedCoursesRef ref,
) {
  final filterState = ref.watch(offeredCoursesFilterProvider);
  final rawAsync = ref.watch(offeredCoursesStreamProvider);

  return rawAsync.whenData((courses) {
    return courses.where((course) {
      final q = filterState.debouncedQuery;
      final matchesQuery = q.isEmpty ||
          course.courseCode.toLowerCase().contains(q) ||
          course.courseName.toLowerCase().contains(q);

      final matchesClass = switch (filterState.classFilter) {
        OfferedClassFilter.all => true,
        OfferedClassFilter.class1 => _classMatches(course.classYear, 1),
        OfferedClassFilter.class2 => _classMatches(course.classYear, 2),
        OfferedClassFilter.class3 => _classMatches(course.classYear, 3),
        OfferedClassFilter.class4 => _classMatches(course.classYear, 4),
      };

      return matchesQuery && matchesClass;
    }).toList();
  });
}

bool _classMatches(String raw, int expected) {
  final trimmed = raw.trim();
  if (trimmed.isEmpty) return false;
  if (trimmed == expected.toString()) return true;
  return trimmed.startsWith('$expected.');
}
