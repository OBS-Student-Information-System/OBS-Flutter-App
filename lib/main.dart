import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

// Import yollarını kendi projene göre kontrol et
import 'core/config/tenants/mtu_config.dart';
import 'features/auth/domain/auth_state.dart';
import 'features/auth/presentation/auth_controller.dart';
import 'features/auth/presentation/login_screen.dart';
import 'features/home/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Hive.initFlutter();
  await Hive.openBox('authBox');
  await Hive.openBox('cacheBox');

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 1. Auth Durumunu Dinle
    final authState = ref.watch(authControllerProvider);
    
    // Config şimdilik hardcoded (İleride main_mtu.dart, main_itu.dart diye ayıracağız)
    final config = MtuConfig(); 

    return MaterialApp(
      title: config.name,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: config.primaryColor,
        colorScheme: ColorScheme.fromSeed(seedColor: config.primaryColor),
        useMaterial3: true,
      ),
      // 2. Duruma Göre Ekran Göster (ROUTER MANTIĞI)
      home: switch (authState.status) {
        AuthStatus.initial || AuthStatus.loading => const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          ),
        AuthStatus.authenticated => const HomeScreen(), // Giriş yapılmışsa Anasayfa
        AuthStatus.unauthenticated => const LoginScreen(), // Değilse Login
      },
    );
  }
}