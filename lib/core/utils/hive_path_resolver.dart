import 'package:flutter/foundation.dart' show kIsWeb;

// dart:io is not available on web — guard every reference behind !kIsWeb.
import 'dart:io' show Directory, Platform;

import 'package:path_provider/path_provider.dart';

/// Returns the directory path that Hive should use for storing `.hive` files.
///
/// | Platform | Root API                        | Path                      |
/// |----------|---------------------------------|---------------------------|
/// | Android  | getApplicationDocumentsDirectory| app sandbox (no subdir)   |
/// | iOS      | getApplicationDocumentsDirectory| app sandbox (no subdir)   |
/// | Linux    | getApplicationSupportDirectory  | `<supportDir>/data`       |
/// | Windows  | getApplicationSupportDirectory  | `<supportDir>/data`       |
/// | macOS    | getApplicationSupportDirectory  | `<supportDir>/data`       |
/// | Web      | —                               | `''` (IndexedDB, ignored) |
Future<String> resolveHivePath() async {
  if (kIsWeb) return '';

  if (Platform.isAndroid || Platform.isIOS) {
    final dir = await getApplicationDocumentsDirectory();
    return dir.path;
  }

  // Desktop: Linux, Windows, macOS
  final supportDir = await getApplicationSupportDirectory();
  final hiveDirPath = '${supportDir.path}/data';
  await Directory(hiveDirPath).create(recursive: true);
  return hiveDirPath;
}
