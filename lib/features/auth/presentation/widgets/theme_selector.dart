import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/theme_mode_provider.dart';

class ThemeSelector extends ConsumerWidget {
  const ThemeSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(appThemeModeProvider);

    // If system, we might want to show that differently, but for now simple toggle
    // or we can cycle: System -> Light -> Dark

    IconData icon;
    if (themeMode == ThemeMode.light) {
      icon = Icons.wb_sunny;
    } else if (themeMode == ThemeMode.dark) {
      icon = Icons.nightlight_round;
    } else {
      icon = Icons.brightness_auto;
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.blueGrey),
        onPressed: () {
          // Cycle: System -> Light -> Dark -> System
          if (themeMode == ThemeMode.system) {
            ref
                .read(appThemeModeProvider.notifier)
                .setThemeMode(ThemeMode.light);
          } else if (themeMode == ThemeMode.light) {
            ref
                .read(appThemeModeProvider.notifier)
                .setThemeMode(ThemeMode.dark);
          } else {
            ref
                .read(appThemeModeProvider.notifier)
                .setThemeMode(ThemeMode.system);
          }
        },
        tooltip: 'Change Theme',
      ),
    );
  }
}
