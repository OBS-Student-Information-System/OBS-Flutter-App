import 'dart:convert';
import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

// ---------------------------------------------------------------------------
// Log Levels
// ---------------------------------------------------------------------------

/// Severity levels for log messages.
///
/// [debug] and [info] are suppressed in release builds via [kDebugMode].
/// [warning], [error], and [fatal] are always emitted.
enum LogLevel {
  /// Verbose diagnostic info — dev only.
  debug,

  /// Informational messages — dev only.
  info,

  /// Potential issues that don't interrupt flow — always visible.
  warning,

  /// Recoverable errors — always visible.
  error,

  /// Unrecoverable / uncaught errors — always visible.
  fatal,
}

// ---------------------------------------------------------------------------
// Log Tags (Module identifiers)
// ---------------------------------------------------------------------------

/// Identifies the source module of a log entry.
enum LogTag {
  auth,
  network,
  cache,
  grades,
  schedule,
  food,
  calendar,
  transcript,
  ui,
  config,
  gpaHistory,
  departmentSchedule,
  enrolledCourses,
  offeredCourses,
  tuition,
  courseRegistration,
}

// ---------------------------------------------------------------------------
// Pluggable Output Interface
// ---------------------------------------------------------------------------

/// Abstract interface for log output destinations.
///
/// Implement this to route logs to Crashlytics, Sentry, file, etc.
/// Only [warning], [error], and [fatal] are forwarded to outputs
/// in release builds.
abstract class LogOutput {
  /// Called for every log entry that passes the level filter.
  void write(LogEntry entry);
}

/// Immutable snapshot of a single log event.
class LogEntry {
  final DateTime timestamp;
  final LogLevel level;
  final LogTag tag;
  final String message;
  final Object? error;
  final StackTrace? stackTrace;

  const LogEntry({
    required this.timestamp,
    required this.level,
    required this.tag,
    required this.message,
    this.error,
    this.stackTrace,
  });

  /// Serializes this entry to a structured JSON map.
  /// Sensitive data is redacted automatically.
  Map<String, dynamic> toJson() => {
        'ts': timestamp.toIso8601String(),
        'level': level.name,
        'tag': tag.name,
        'msg': AppLogger.redact(message),
        if (error != null) 'error': AppLogger.redact(error.toString()),
        if (stackTrace != null) 'stackTrace': stackTrace.toString(),
      };
}

// ---------------------------------------------------------------------------
// AppLogger — Centralized Singleton
// ---------------------------------------------------------------------------

/// Centralized logging utility for the OBS application.
///
/// **Usage:**
/// ```dart
/// AppLogger.d(LogTag.auth, 'Loading captcha...');
/// AppLogger.e(LogTag.cache, 'Hive read failed', error: e, stackTrace: st);
/// final data = await AppLogger.time(LogTag.network, 'initLogin', () => repo.initLogin());
/// ```
///
/// **Level gating:**
/// - [LogLevel.debug] and [LogLevel.info] → visible only in debug builds.
/// - [LogLevel.warning]+ → always visible.
///
/// **Extensibility:**
/// Call [AppLogger.addOutput] to plug in Crashlytics / Sentry without
/// touching any call site.
class AppLogger {
  AppLogger._();

  static final List<LogOutput> _outputs = [];

  // ── Ring Buffer ─────────────────────────────────────────────────────────

  /// Maximum number of log entries kept in memory.
  static const int bufferCapacity = 500;

  static final List<LogEntry?> _buffer =
      List<LogEntry?>.filled(bufferCapacity, null);
  static int _bufferIndex = 0;
  static int _bufferCount = 0;

  // ── Sensitive Data Patterns ─────────────────────────────────────────────

  /// Keywords whose values should be masked in log output.
  static const _sensitiveKeys = [
    'password',
    'cookie',
    'cookies',
    'token',
    'secret',
    'authorization',
    'auth_cookies',
    'session',
  ];

  /// Matches `"key": "value"` or `"key": value` patterns in JSON-like strings.
  static final _jsonPairPattern = RegExp(
    r'"(' + _sensitiveKeys.join('|') + r')"\s*:\s*("(?:[^"\\]|\\.)*"|\S+)',
    caseSensitive: false,
  );

  /// Matches `key=value` patterns in query-string-like strings.
  static final _kvPairPattern = RegExp(
    r'(' + _sensitiveKeys.join('|') + r')=([^\s&,;]+)',
    caseSensitive: false,
  );

  // ── Public API ──────────────────────────────────────────────────────────

  /// Debug — verbose diagnostics, dev only.
  static void d(LogTag tag, String message) =>
      _log(LogLevel.debug, tag, message);

  /// Info — general flow information, dev only.
  static void i(LogTag tag, String message) =>
      _log(LogLevel.info, tag, message);

  /// Warning — unexpected but recoverable, always visible.
  static void w(LogTag tag, String message,
          {Object? error, StackTrace? stackTrace}) =>
      _log(LogLevel.warning, tag, message,
          error: error, stackTrace: stackTrace);

  /// Error — operation failed but app can continue, always visible.
  static void e(LogTag tag, String message,
          {Object? error, StackTrace? stackTrace}) =>
      _log(LogLevel.error, tag, message, error: error, stackTrace: stackTrace);

  /// Fatal — unrecoverable / uncaught, always visible.
  static void f(LogTag tag, String message,
          {Object? error, StackTrace? stackTrace}) =>
      _log(LogLevel.fatal, tag, message, error: error, stackTrace: stackTrace);

  // ── Performance Timer ───────────────────────────────────────────────────

  /// Measures and logs the execution time of an async operation.
  ///
  /// ```dart
  /// final result = await AppLogger.time(
  ///   LogTag.network, 'fetchGrades', () => repo.getGrades(),
  /// );
  /// ```
  static Future<T> time<T>(
    LogTag tag,
    String label,
    Future<T> Function() fn,
  ) async {
    final sw = Stopwatch()..start();
    try {
      final result = await fn();
      sw.stop();
      d(tag, '$label completed in ${sw.elapsedMilliseconds}ms');
      return result;
    } catch (e, st) {
      sw.stop();
      AppLogger.e(tag, '$label failed after ${sw.elapsedMilliseconds}ms',
          error: e, stackTrace: st);
      rethrow;
    }
  }

  // ── Ring Buffer Access ──────────────────────────────────────────────────

  /// Returns recent log entries (oldest first, newest last).
  static List<LogEntry> getRecentLogs() {
    final result = <LogEntry>[];
    if (_bufferCount == 0) return result;

    final total = _bufferCount < bufferCapacity ? _bufferCount : bufferCapacity;
    final start = _bufferCount < bufferCapacity ? 0 : _bufferIndex;

    for (int i = 0; i < total; i++) {
      final entry = _buffer[(start + i) % bufferCapacity];
      if (entry != null) result.add(entry);
    }
    return result;
  }

  /// Exports recent logs as a formatted JSON string.
  static String exportLogsAsJson() {
    final entries = getRecentLogs().map((e) => e.toJson()).toList();
    return const JsonEncoder.withIndent('  ').convert(entries);
  }

  /// Clears the in-memory ring buffer.
  static void clearBuffer() {
    for (int i = 0; i < bufferCapacity; i++) {
      _buffer[i] = null;
    }
    _bufferIndex = 0;
    _bufferCount = 0;
  }

  // ── Output Management ───────────────────────────────────────────────────

  /// Register a [LogOutput] sink (e.g. Crashlytics, Sentry, file writer).
  static void addOutput(LogOutput output) => _outputs.add(output);

  /// Remove a previously registered [LogOutput].
  static void removeOutput(LogOutput output) => _outputs.remove(output);

  // ── Redaction ───────────────────────────────────────────────────────────

  /// Masks sensitive values in a string (passwords, cookies, tokens, etc.).
  ///
  /// Handles both JSON-like (`"key": "value"`) and query-string-like
  /// (`key=value`) patterns. Public so [LogEntry.toJson] can use it.
  @visibleForTesting
  static String redact(String input) {
    var result = input;
    // Mask JSON-style: "password": "secret123" → "password": "***"
    result = result.replaceAllMapped(
      _jsonPairPattern,
      (m) => '"${m[1]}": "***"',
    );
    // Mask KV-style: password=secret123 → password=***
    result = result.replaceAllMapped(
      _kvPairPattern,
      (m) => '${m[1]}=***',
    );
    return result;
  }

  // ── Internal ────────────────────────────────────────────────────────────

  static void _log(
    LogLevel level,
    LogTag tag,
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    // Gate: suppress debug/info in release builds.
    if (!kDebugMode && (level == LogLevel.debug || level == LogLevel.info)) {
      return;
    }

    final now = DateTime.now();

    // Store in ring buffer (before redaction for full internal diagnostics).
    final entry = LogEntry(
      timestamp: now,
      level: level,
      tag: tag,
      message: message,
      error: error,
      stackTrace: stackTrace,
    );
    _buffer[_bufferIndex] = entry;
    _bufferIndex = (_bufferIndex + 1) % bufferCapacity;
    _bufferCount++;

    // Format for console output (with redaction).
    final label = _levelLabel(level);
    final tagName = tag.name.toUpperCase();
    final safeMessage = redact(message);
    final timeStr =
        '${_pad(now.hour)}:${_pad(now.minute)}:${_pad(now.second)}.${_pad3(now.millisecond)}';

    final buffer = StringBuffer('[$timeStr] [$label] [$tagName] $safeMessage');

    if (error != null) {
      buffer.write('\n  ↳ Error: ${redact(error.toString())}');
    }
    if (stackTrace != null) {
      buffer.write('\n  ↳ StackTrace:\n$stackTrace');
    }

    final formatted = buffer.toString();

    // Route to dart:developer for IDE integration (DevTools, console).
    developer.log(
      formatted,
      name: 'OBS',
      level: _devLogLevel(level),
      error: error,
      stackTrace: stackTrace,
    );

    // Forward to pluggable outputs (Crashlytics, Sentry, etc.).
    if (_outputs.isNotEmpty) {
      for (final output in _outputs) {
        try {
          output.write(entry);
        } catch (_) {
          // Never let a broken output sink crash the app.
        }
      }
    }
  }

  // ── Formatting Helpers ──────────────────────────────────────────────────

  static String _levelLabel(LogLevel level) {
    switch (level) {
      case LogLevel.debug:
        return 'DEBUG';
      case LogLevel.info:
        return 'INFO ';
      case LogLevel.warning:
        return 'WARN ';
      case LogLevel.error:
        return 'ERROR';
      case LogLevel.fatal:
        return 'FATAL';
    }
  }

  /// Maps [LogLevel] to `dart:developer` severity integers.
  static int _devLogLevel(LogLevel level) {
    switch (level) {
      case LogLevel.debug:
        return 500; // FINE
      case LogLevel.info:
        return 800; // INFO
      case LogLevel.warning:
        return 900; // WARNING
      case LogLevel.error:
        return 1000; // SEVERE
      case LogLevel.fatal:
        return 1200; // SHOUT
    }
  }

  static String _pad(int n) => n.toString().padLeft(2, '0');
  static String _pad3(int n) => n.toString().padLeft(3, '0');

  // ── Test Helpers ────────────────────────────────────────────────────────

  /// Resets all internal state. Only for use in tests.
  @visibleForTesting
  static void resetForTesting() {
    _outputs.clear();
    clearBuffer();
  }
}
