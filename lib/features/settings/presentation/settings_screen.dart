import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/locale_provider.dart';
import '../../../core/providers/theme_settings_provider.dart';
import '../../../core/utils/storage_cleaner.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../auth/presentation/controllers/auth_controller.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final settings = ref.watch(themeSettingsControllerProvider);
    final currentLocale = ref.watch(appLocaleProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settingsTitle),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildCard(
                context,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.settingsAppearanceTitle,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SegmentedButton<ThemeMode>(
                      segments: [
                        ButtonSegment<ThemeMode>(
                          value: ThemeMode.system,
                          label: Text(l10n.settingsThemeSystem),
                          icon: const Icon(Icons.brightness_auto),
                        ),
                        ButtonSegment<ThemeMode>(
                          value: ThemeMode.light,
                          label: Text(l10n.settingsThemeLight),
                          icon: const Icon(Icons.light_mode_outlined),
                        ),
                        ButtonSegment<ThemeMode>(
                          value: ThemeMode.dark,
                          label: Text(l10n.settingsThemeDark),
                          icon: const Icon(Icons.dark_mode_outlined),
                        ),
                      ],
                      selected: {settings.themeMode},
                      onSelectionChanged: (selection) {
                        ref
                            .read(themeSettingsControllerProvider.notifier)
                            .setThemeMode(selection.first);
                      },
                    ),
                    const SizedBox(height: 12),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      value: settings.highContrastEnabled,
                      onChanged: (value) {
                        ref
                            .read(themeSettingsControllerProvider.notifier)
                            .setHighContrast(value);
                      },
                      title: Text(l10n.settingsHighContrastTitle),
                      subtitle: Text(l10n.settingsHighContrastSubtitle),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _buildCard(
                context,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.settingsReadabilityTitle,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      l10n.settingsTextScaleLabel(
                        settings.textScaleFactor.toStringAsFixed(2),
                      ),
                      style: theme.textTheme.bodyMedium,
                    ),
                    Slider(
                      value: settings.textScaleFactor,
                      min: 0.8,
                      max: 1.5,
                      divisions: 14,
                      label: settings.textScaleFactor.toStringAsFixed(2),
                      onChanged: (value) {
                        ref
                            .read(themeSettingsControllerProvider.notifier)
                            .setTextScaleFactor(value);
                      },
                    ),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: theme.colorScheme.outline),
                      ),
                      child: Text(
                        l10n.settingsTextPreview,
                        style: theme.textTheme.bodyLarge,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      value: settings.useDyslexicFont,
                      onChanged: (value) {
                        ref
                            .read(themeSettingsControllerProvider.notifier)
                            .setDyslexicFont(value);
                      },
                      title: Text(l10n.settingsDyslexicFontTitle),
                      subtitle: Text(l10n.settingsDyslexicFontSubtitle),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _buildCard(
                context,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.settingsLocalizationTitle,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.settingsAppLanguageTitle),
                      subtitle: Text(l10n.settingsAppLanguageSubtitle),
                      trailing: Text(
                        currentLocale.languageCode == 'tr'
                            ? l10n.settingsLanguageTurkish
                            : l10n.settingsLanguageEnglish,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onTap: () => _showLanguageSelector(context, ref, l10n),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _buildCard(
                context,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.settingsDataSectionTitle,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.delete_outline),
                      iconColor: theme.colorScheme.error,
                      title: Text(
                        l10n.settingsClearLocalData,
                        style: TextStyle(color: theme.colorScheme.error),
                      ),
                      subtitle: Text(l10n.settingsClearLocalDataSubtitle),
                      onTap: () => _showClearDataDialog(context, ref, l10n),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard(BuildContext context, {required Widget child}) {
    final theme = Theme.of(context);
    return Card(
      color: theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: child,
      ),
    );
  }

  void _showClearDataDialog(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        var isLoading = false;
        return StatefulBuilder(
          builder: (builderContext, setState) {
            final colorScheme = Theme.of(builderContext).colorScheme;
            return AlertDialog(
              title: Text(l10n.settingsClearLocalDataConfirmTitle),
              content: Text(l10n.settingsClearLocalDataConfirmMessage),
              actions: [
                TextButton(
                  onPressed:
                      isLoading ? null : () => Navigator.pop(dialogContext),
                  child: Text(l10n.settingsClearLocalDataCancelButton),
                ),
                TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: colorScheme.error,
                  ),
                  onPressed: isLoading
                      ? null
                      : () async {
                          setState(() => isLoading = true);
                          await clearLocalData();
                          if (dialogContext.mounted) {
                            Navigator.pop(dialogContext);
                          }
                          ref
                              .read(authControllerProvider.notifier)
                              .logout();
                        },
                  child: isLoading
                      ? SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: colorScheme.error,
                          ),
                        )
                      : Text(l10n.settingsClearLocalDataConfirmButton),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showLanguageSelector(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) {
    final currentLocale = ref.read(appLocaleProvider);
    showModalBottomSheet<void>(
      context: context,
      builder: (modalContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(l10n.settingsLanguageTurkish),
                trailing: currentLocale.languageCode == 'tr'
                    ? const Icon(Icons.check)
                    : null,
                onTap: () async {
                  await ref
                      .read(appLocaleProvider.notifier)
                      .setLocale(const Locale('tr'));
                  if (modalContext.mounted) {
                    Navigator.pop(modalContext);
                  }
                },
              ),
              ListTile(
                title: Text(l10n.settingsLanguageEnglish),
                trailing: currentLocale.languageCode == 'en'
                    ? const Icon(Icons.check)
                    : null,
                onTap: () async {
                  await ref
                      .read(appLocaleProvider.notifier)
                      .setLocale(const Locale('en'));
                  if (modalContext.mounted) {
                    Navigator.pop(modalContext);
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
