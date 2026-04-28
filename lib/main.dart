import 'dart:ui';

import 'package:flutter/material.dart';
import 'core/utils/app_logger.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import '../../l10n/generated/app_localizations.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/theme/theme_provider.dart';
import 'core/config/tenant_config_provider.dart';
import 'core/providers/locale_provider.dart';
import 'core/providers/theme_settings_provider.dart';
import 'features/calendar/data/models/calendar_hive_model.dart';
import 'features/grades/data/models/grade_hive_model.dart';
import 'features/transcript/data/models/transcript_hive_model.dart';
import 'features/user_manual/data/models/user_manual_hive_model.dart';
import 'features/personal_info/data/models/personal_info_hive_model.dart';

import 'features/auth/domain/entities/user_entity.dart';
import 'features/auth/data/models/user_hive_model.dart';
import 'features/auth/presentation/controllers/auth_controller.dart';
import 'features/auth/presentation/login_screen.dart';
import 'features/home/presentation/home_screen.dart';

import 'core/constants/storage_constants.dart';
import 'core/utils/hive_path_resolver.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Global error handlers — safety net for uncaught exceptions.
  FlutterError.onError = (details) {
    AppLogger.f(LogTag.ui, 'Flutter Framework Error',
        error: details.exception, stackTrace: details.stack);
  };

  PlatformDispatcher.instance.onError = (error, stack) {
    AppLogger.f(LogTag.ui, 'Uncaught Platform Error',
        error: error, stackTrace: stack);
    return true;
  };

  // Initialize Hive with a platform-appropriate path.
  // Desktop → <appSupportDir>/data/   Mobile → app sandbox   Web → IndexedDB
  // SYNC NOTE: The adapter registrations and box list below are mirrored in
  // lib/core/utils/storage_cleaner.dart — keep both files in sync.
  final hivePath = await resolveHivePath();
  await Hive.initFlutter(hivePath.isEmpty ? null : hivePath);

  // Register Adapters
  Hive.registerAdapter(UserHiveModelAdapter());
  Hive.registerAdapter(CalendarHiveModelAdapter());
  Hive.registerAdapter(GradeHiveModelAdapter());
  Hive.registerAdapter(TranscriptHiveModelAdapter());
  Hive.registerAdapter(UserManualHiveModelAdapter());
  Hive.registerAdapter(PersonalInfoHiveModelAdapter());

  // Open all boxes in parallel to reduce startup time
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

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch tenant config
    final tenantConfigAsync = ref.watch(tenantConfigProvider);

    // Watch settings
    final themeSettings = ref.watch(themeSettingsControllerProvider);
    final locale = ref.watch(appLocaleProvider);

    // Handle config loading/error
    return tenantConfigAsync.when(
      loading: () => const MaterialApp(
        home: Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
      ),
      error: (error, stack) => MaterialApp(
        home: Scaffold(
          body: Center(
            // TODO: L10n is not available before MaterialApp builds.
            // Using a neutral English fallback here.
            child: Text('Configuration Error: $error'),
          ),
        ),
      ),
      data: (config) {
        // Load themes based on brightness
        // We use .valueOrNull to avoid blocking if theme generation is async/slow,
        // though it should be fast. Defaulting to standard themes if not ready.
        final lightThemeAsync = ref.watch(appThemeProvider(Brightness.light));
        final darkThemeAsync = ref.watch(appThemeProvider(Brightness.dark));
        final lightTheme = lightThemeAsync.valueOrNull ?? ThemeData.light();
        final darkTheme = darkThemeAsync.valueOrNull ?? ThemeData.dark();

        return MaterialApp(
          title: config.institution.nameShort,
          debugShowCheckedModeBanner: false,

          // Theme Configuration
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: themeSettings.themeMode,

          // Localization
          locale: locale,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) {
            final builderThemeSettings =
                ref.watch(themeSettingsControllerProvider);
            final mediaQuery = MediaQuery.of(context);
            final scaledMediaQuery = mediaQuery.copyWith(
              textScaler:
                  TextScaler.linear(builderThemeSettings.textScaleFactor),
            );
            return MediaQuery(
              data: scaledMediaQuery,
              child: child!,
            );
          },

          // Routing
          home: const _AuthWrapper(),
        );
      },
    );
  }
}

class _AuthWrapper extends ConsumerWidget {
  const _AuthWrapper();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<UserEntity?> authState = ref.watch(authControllerProvider);

    return authState.when(
      data: (user) {
        if (user != null) {
          return const HomeScreen(); // Authenticated
        }
        return const LoginScreen(); // Unauthenticated
      },
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (error, stack) =>
          const LoginScreen(), // Fallback to login on error
    );
  }
}
