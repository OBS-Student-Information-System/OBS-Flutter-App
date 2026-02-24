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
import 'core/providers/theme_mode_provider.dart';
import 'features/calendar/domain/entities/calendar_entity.dart';
import 'features/grades/domain/grade.dart';
import 'features/transcript/domain/transcript_model.dart';

import 'features/auth/domain/entities/user_entity.dart';
import 'features/auth/presentation/controllers/auth_controller.dart';
import 'features/auth/presentation/login_screen.dart';
import 'features/home/presentation/home_screen.dart';

import 'core/constants/storage_constants.dart';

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

  // Initialize Hive
  await Hive.initFlutter();

  // Register Adapters
  Hive.registerAdapter(CalendarEntityAdapter());
  Hive.registerAdapter(GradeAdapter());
  Hive.registerAdapter(TranscriptAdapter());

  // Open all boxes at startup to prevent race conditions in providers
  await Hive.openBox(StorageConstants.boxAuth);
  await Hive.openBox<Grade>(StorageConstants.boxGrade);
  await Hive.openBox('schedule_cache'); // Defined in ScheduleRepository
  await Hive.openBox(StorageConstants.boxTranscript);
  await Hive.openBox('settingsBox');
  await Hive.openBox<CalendarEntity>('calendarBox');

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch tenant config
    final tenantConfigAsync = ref.watch(tenantConfigProvider);

    // Watch settings
    final themeMode = ref.watch(appThemeModeProvider);
    final locale = ref.watch(appLocaleProvider);

    // Watch auth state (for side effects/redirection if needed)
    ref.watch(authControllerProvider);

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
        final lightTheme =
            ref.watch(appThemeProvider(Brightness.light)).valueOrNull ??
                ThemeData.light();
        final darkTheme =
            ref.watch(appThemeProvider(Brightness.dark)).valueOrNull ??
                ThemeData.dark();

        return MaterialApp(
          title: config.institution.nameShort,
          debugShowCheckedModeBanner: false,

          // Theme Configuration
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: themeMode,

          // Localization
          locale: locale,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,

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
