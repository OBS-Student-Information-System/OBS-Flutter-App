import 'package:flutter_test/flutter_test.dart';
import 'package:obs_app/core/utils/app_logger.dart';

/// Mock [LogOutput] that captures entries for assertion.
class _MockLogOutput extends LogOutput {
  final List<LogEntry> entries = [];

  @override
  void write(LogEntry entry) => entries.add(entry);
}

void main() {
  setUp(() {
    AppLogger.resetForTesting();
  });

  group('LogOutput plugin', () {
    test('registered output receives log entries', () {
      final mock = _MockLogOutput();
      AppLogger.addOutput(mock);

      AppLogger.w(LogTag.auth, 'Test warning');

      expect(mock.entries, hasLength(1));
      expect(mock.entries.first.tag, LogTag.auth);
      expect(mock.entries.first.level, LogLevel.warning);
      expect(mock.entries.first.message, 'Test warning');
    });

    test('removed output stops receiving entries', () {
      final mock = _MockLogOutput();
      AppLogger.addOutput(mock);
      AppLogger.w(LogTag.auth, 'First');

      AppLogger.removeOutput(mock);
      AppLogger.w(LogTag.auth, 'Second');

      expect(mock.entries, hasLength(1));
    });

    test('broken output does not crash the logger', () {
      final brokenOutput = _BrokenLogOutput();
      AppLogger.addOutput(brokenOutput);

      // Should not throw
      expect(
        () => AppLogger.e(LogTag.network, 'This should not crash'),
        returnsNormally,
      );
    });
  });

  group('Ring buffer', () {
    test('stores and retrieves log entries', () {
      AppLogger.w(LogTag.cache, 'Entry 1');
      AppLogger.w(LogTag.cache, 'Entry 2');
      AppLogger.w(LogTag.cache, 'Entry 3');

      final logs = AppLogger.getRecentLogs();
      expect(logs, hasLength(3));
      expect(logs[0].message, 'Entry 1');
      expect(logs[2].message, 'Entry 3');
    });

    test('overflow wraps around correctly', () {
      // Fill buffer past capacity
      for (int i = 0; i < AppLogger.bufferCapacity + 10; i++) {
        AppLogger.w(LogTag.ui, 'Entry $i');
      }

      final logs = AppLogger.getRecentLogs();
      expect(logs, hasLength(AppLogger.bufferCapacity));

      // Oldest entry should be #10 (first 10 were evicted)
      expect(logs.first.message, 'Entry 10');
      // Newest entry should be the last one written
      expect(logs.last.message, 'Entry ${AppLogger.bufferCapacity + 9}');
    });

    test('clearBuffer resets everything', () {
      AppLogger.w(LogTag.ui, 'Something');
      expect(AppLogger.getRecentLogs(), isNotEmpty);

      AppLogger.clearBuffer();
      expect(AppLogger.getRecentLogs(), isEmpty);
    });

    test('exportLogsAsJson returns valid JSON', () {
      AppLogger.w(LogTag.auth, 'Test export');

      final json = AppLogger.exportLogsAsJson();
      expect(json, contains('"level": "warning"'));
      expect(json, contains('"tag": "auth"'));
      expect(json, contains('"msg": "Test export"'));
    });
  });

  group('LogEntry.toJson()', () {
    test('serializes all fields correctly', () {
      final entry = LogEntry(
        timestamp: DateTime(2026, 2, 24, 10, 30, 0),
        level: LogLevel.error,
        tag: LogTag.network,
        message: 'Connection failed',
        error: Exception('timeout'),
      );

      final json = entry.toJson();
      expect(json['ts'], '2026-02-24T10:30:00.000');
      expect(json['level'], 'error');
      expect(json['tag'], 'network');
      expect(json['msg'], 'Connection failed');
      expect(json['error'], contains('timeout'));
    });

    test('omits null error and stackTrace', () {
      final entry = LogEntry(
        timestamp: DateTime.now(),
        level: LogLevel.debug,
        tag: LogTag.ui,
        message: 'Simple message',
      );

      final json = entry.toJson();
      expect(json.containsKey('error'), isFalse);
      expect(json.containsKey('stackTrace'), isFalse);
    });
  });

  group('Sensitive data redaction', () {
    test('masks JSON-style password values', () {
      const input = '{"username": "eren", "password": "superSecret123"}';
      final result = AppLogger.redact(input);

      expect(result, contains('"username": "eren"'));
      expect(result, contains('"password": "***"'));
      expect(result, isNot(contains('superSecret123')));
    });

    test('masks JSON-style cookie values', () {
      const input = '{"cookies": "session=abc123; path=/"}';
      final result = AppLogger.redact(input);

      expect(result, contains('"cookies": "***"'));
      expect(result, isNot(contains('session=abc123')));
    });

    test('masks JSON-style token values', () {
      const input = '{"token": "eyJhbGciOiJIUzI1NiJ9.payload.sig"}';
      final result = AppLogger.redact(input);

      expect(result, contains('"token": "***"'));
    });

    test('masks query-string-style key=value pairs', () {
      const input = 'Login failed: password=myPass&cookie=abc123';
      final result = AppLogger.redact(input);

      expect(result, contains('password=***'));
      expect(result, contains('cookie=***'));
      expect(result, isNot(contains('myPass')));
    });

    test('preserves non-sensitive data', () {
      const input = 'User eren logged in at 10:30';
      final result = AppLogger.redact(input);

      expect(result, equals(input));
    });

    test('toJson applies redaction automatically', () {
      final entry = LogEntry(
        timestamp: DateTime.now(),
        level: LogLevel.warning,
        tag: LogTag.auth,
        message: 'Login with password=secret123',
      );

      final json = entry.toJson();
      expect(json['msg'], contains('password=***'));
      expect(json['msg'], isNot(contains('secret123')));
    });
  });

  group('AppLogger.time()', () {
    test('measures successful async operation', () async {
      final mock = _MockLogOutput();
      AppLogger.addOutput(mock);

      final result = await AppLogger.time(
        LogTag.network,
        'testOp',
        () async {
          await Future.delayed(const Duration(milliseconds: 50));
          return 42;
        },
      );

      expect(result, 42);
      // Should have logged a debug entry with timing info
      final logs = AppLogger.getRecentLogs();
      expect(
        logs.any((e) =>
            e.message.contains('testOp') && e.message.contains('completed in')),
        isTrue,
      );
    });

    test('logs and rethrows on failure', () async {
      final mock = _MockLogOutput();
      AppLogger.addOutput(mock);

      expect(
        () => AppLogger.time(
          LogTag.network,
          'failOp',
          () async => throw Exception('boom'),
        ),
        throwsA(isA<Exception>()),
      );
    });
  });
}

/// A [LogOutput] that always throws, used to verify crash-safety.
class _BrokenLogOutput extends LogOutput {
  @override
  void write(LogEntry entry) => throw Exception('Output is broken');
}
