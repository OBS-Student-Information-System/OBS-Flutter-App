import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/theme_settings_provider.dart';
import '../../../../l10n/generated/app_localizations.dart';

class ThemeSelector extends ConsumerWidget {
  const ThemeSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeSettingsControllerProvider).themeMode;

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

    final theme = Theme.of(context);

    // ... (icon logic)

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.colorScheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: theme.shadowColor.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IconButton(
        icon: Icon(icon, color: theme.colorScheme.onSurfaceVariant),
        onPressed: () {
          // Cycle: System -> Light -> Dark -> System
          if (themeMode == ThemeMode.system) {
            ref
                .read(themeSettingsControllerProvider.notifier)
                .setThemeMode(ThemeMode.light);
          } else if (themeMode == ThemeMode.light) {
            ref
                .read(themeSettingsControllerProvider.notifier)
                .setThemeMode(ThemeMode.dark);
          } else {
            ref
                .read(themeSettingsControllerProvider.notifier)
                .setThemeMode(ThemeMode.system);
          }
        },
        tooltip: AppLocalizations.of(context)!.changeThemeTooltip,
      ),
    );
  }
}
