import 'package:flutter/foundation.dart' show kIsWeb;

// dart:io is not available on web — guard every reference behind !kIsWeb.
import 'dart:io' show Directory, Platform;

import 'package:hive_flutter/hive_flutter.dart';

import '../constants/storage_constants.dart';
import '../utils/app_logger.dart';
import '../utils/hive_path_resolver.dart';

import '../../features/auth/data/models/user_hive_model.dart';
import '../../features/calendar/data/models/calendar_hive_model.dart';
import '../../features/grades/data/models/grade_hive_model.dart';
import '../../features/personal_info/data/models/personal_info_hive_model.dart';
import '../../features/transcript/data/models/transcript_hive_model.dart';
import '../../features/user_manual/data/models/user_manual_hive_model.dart';

// SYNC NOTE: The re-initialization block below must mirror main.dart exactly.
// If adapters or boxes change in main.dart, update this file in parallel.
// See: lib/main.dart — the Hive init sequence starts at `void main()`.

/// Wipes all local Hive data and re-initializes storage so the app can
/// continue running without a restart.
///
/// Does NOT call AuthRepository.logout() — the caller is responsible for
/// triggering navigation to LoginScreen after this function returns.
Future<void> clearLocalData() async {
  AppLogger.w(LogTag.cache, 'Local data cleared by user');

  if (!kIsWeb && (Platform.isLinux || Platform.isWindows || Platform.isMacOS)) {
    // Desktop: close boxes first, then delete the entire data/ directory so no
    // orphaned files remain. deleteFromDisk() iterates _boxes which is empty
    // after close(), so directory deletion is the reliable path here.
    final path = await resolveHivePath();
    await Hive.close();
    final dir = Directory(path);
    if (await dir.exists()) {
      await dir.delete(recursive: true);
    }
  } else {
    // Mobile / web: deleteFromDisk() closes all open boxes and deletes files.
    await Hive.deleteFromDisk();
  }

  // Re-initialize — mirrors main.dart init sequence.
  final hivePath = await resolveHivePath();
  await Hive.initFlutter(hivePath.isEmpty ? null : hivePath);

  // Adapters survive Hive.close() / deleteFromDisk() in memory; use
  // override: true so re-registration does not throw on a warm restart.
  Hive.registerAdapter(UserHiveModelAdapter(), override: true);
  Hive.registerAdapter(CalendarHiveModelAdapter(), override: true);
  Hive.registerAdapter(GradeHiveModelAdapter(), override: true);
  Hive.registerAdapter(TranscriptHiveModelAdapter(), override: true);
  Hive.registerAdapter(UserManualHiveModelAdapter(), override: true);
  Hive.registerAdapter(PersonalInfoHiveModelAdapter(), override: true);

  await Future.wait([
    Hive.openBox(StorageConstants.boxAuth),
    Hive.openBox<GradeHiveModel>(StorageConstants.boxGrade),
    Hive.openBox(StorageConstants.boxSchedule),
    Hive.openBox<TranscriptHiveModel>(StorageConstants.boxTranscript),
    Hive.openBox(StorageConstants.boxInteractiveTranscript),
    Hive.openBox(StorageConstants.boxCurriculumStatus),
    Hive.openBox(StorageConstants.boxSettings),
    Hive.openBox<CalendarHiveModel>(StorageConstants.boxCalendar),
    Hive.openBox<UserManualHiveModel>(StorageConstants.boxUserManual),
    Hive.openBox<PersonalInfoHiveModel>(StorageConstants.boxPersonalInfo),
    Hive.openBox(StorageConstants.boxStudentFile),
    Hive.openBox(StorageConstants.boxGpaHistory),
    Hive.openBox(StorageConstants.boxDepartmentSchedule),
    Hive.openBox(StorageConstants.boxEnrolledCourses),
    Hive.openBox(StorageConstants.boxOfferedCourses),
    Hive.openBox(StorageConstants.boxTuition),
    Hive.openBox(StorageConstants.boxCourseRegistration),
  ]);
}
