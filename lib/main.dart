import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import '../../l10n/generated/app_localizations.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/theme/theme_provider.dart';
import 'core/config/tenant_config_provider.dart';
import 'core/providers/locale_provider.dart';
import 'features/auth/domain/auth_state.dart';
import 'features/auth/presentation/auth_controller.dart';
import 'features/auth/presentation/login_screen.dart';
import 'features/home/screens/home_screen.dart';
import 'features/grades/domain/grade.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  // Register Hive adapters
  Hive.registerAdapter(GradeAdapter());

  await Hive.openBox('authBox');
  await Hive.openBox('cacheBox');
  await Hive.openBox('settingsBox');

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch tenant config and theme
    final tenantConfigAsync = ref.watch(tenantConfigProvider);
    final themeAsync = ref.watch(appThemeProvider);
    final locale = ref.watch(appLocaleProvider);

    // Watch auth state
    final authState = ref.watch(authControllerProvider);

    // Handle async loading states
    return tenantConfigAsync.when(
      loading: () => const MaterialApp(
        home: Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
      ),
      error: (error, stack) => MaterialApp(
        home: Scaffold(
          body: Center(
            child: Text('Config Error: $error'),
          ),
        ),
      ),
      data: (config) {
        return themeAsync.when(
          loading: () => MaterialApp(
            title: config.institution.nameShort,
            home: const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            ),
          ),
          error: (error, stack) => MaterialApp(
            title: config.institution.nameShort,
            home: Scaffold(
              body: Center(child: Text('Theme Error: $error')),
            ),
          ),
          data: (theme) {
            return MaterialApp(
              title: config.institution.nameShort,
              debugShowCheckedModeBanner: false,
              theme: theme, // Theme from Theme Engine v2.0
              locale: locale,

              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: AppLocalizations.supportedLocales,

              // Route based on auth state
              home: switch (authState.status) {
                AuthStatus.initial || AuthStatus.loading => const Scaffold(
                    body: Center(child: CircularProgressIndicator()),
                  ),
                AuthStatus.authenticated => const HomeScreen(),
                AuthStatus.unauthenticated => const LoginScreen(),
              },
            );
          },
        );
      },
    );
  }
}
