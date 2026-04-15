import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../core/theme/theme_generator.dart';
import '../../../../core/utils/app_logger.dart';
import '../../../settings/presentation/settings_screen.dart';
import '../../application/dashboard_provider.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';

class ProfileHeader extends ConsumerWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final metricsAsync = ref.watch(dashboardMetricsProvider);
    final authState = ref.watch(authControllerProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final appColors = theme.appColors;
    final l10n = AppLocalizations.of(context)!;

    // Extract profile photo from auth state
    final profilePhoto = authState.valueOrNull?.profilePhoto;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left: Greeting
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                metricsAsync.when(
                  data: (metrics) => Text(
                    "${_greetingText(l10n, metrics.greeting)}, ${_cleanName(l10n, metrics.studentName)} 👋",
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.primary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  loading: () => Text(
                    l10n.loadingText,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: appColors.textSecondary,
                    ),
                  ),
                  error: (_, __) => Text(
                    l10n.helloFallback,
                    style: theme.textTheme.titleLarge,
                  ),
                ),
              ],
            ),
          ),

          // Right: Avatar & Notification
          Row(
            children: [
              // Notification Icon
              Stack(
                children: [
                  IconButton(
                    onPressed: () {}, // TODO: Şu an aktif değil uyarısı ver
                    icon: Icon(Icons.notifications_outlined,
                        color: colorScheme.onSurface),
                  ),
                  Positioned(
                    right: 12,
                    top: 12,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color:
                            appColors.warning, // Use warning instead of accent
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 8),
              // Profile Avatar
              GestureDetector(
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (context) => Container(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ListTile(
                            leading: Icon(
                              Icons.settings_outlined,
                              color: colorScheme.onSurface,
                            ),
                            title: Text(
                              l10n.settingsTitle,
                              style: TextStyle(color: colorScheme.onSurface),
                            ),
                            onTap: () {
                              Navigator.pop(context);
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => const SettingsScreen(),
                                ),
                              );
                            },
                          ),
                          ListTile(
                            leading:
                                Icon(Icons.logout, color: colorScheme.error),
                            title: Text(l10n.logoutButton,
                                style: TextStyle(color: colorScheme.error)),
                            onTap: () {
                              Navigator.pop(context); // Close sheet
                              // Call Logout
                              ref
                                  .read(authControllerProvider.notifier)
                                  .logout();
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
                child: _buildAvatar(profilePhoto, colorScheme),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Static cache to avoid re-decoding base64 on every build
  static String? _cachedPhotoKey;
  static Uint8List? _cachedPhotoBytes;

  Widget _buildAvatar(String? profilePhoto, ColorScheme colorScheme) {
    if (profilePhoto != null && profilePhoto.isNotEmpty) {
      try {
        // Only decode if photo data actually changed
        if (_cachedPhotoKey != profilePhoto) {
          _cachedPhotoBytes = base64Decode(profilePhoto);
          _cachedPhotoKey = profilePhoto;
        }
        return CircleAvatar(
          radius: 20,
          backgroundImage: MemoryImage(_cachedPhotoBytes!),
          backgroundColor: colorScheme.primary.withValues(alpha: 0.1),
        );
      } catch (e) {
        _cachedPhotoKey = null;
        _cachedPhotoBytes = null;
        AppLogger.w(LogTag.ui, 'Profile photo base64 decode failed', error: e);
      }
    }
    return CircleAvatar(
      radius: 20,
      backgroundColor: colorScheme.primary.withValues(alpha: 0.1),
      child: Icon(Icons.person, color: colorScheme.primary),
    );
  }

  /// Map GreetingType enum to localized string.
  String _greetingText(AppLocalizations l10n, GreetingType type) {
    switch (type) {
      case GreetingType.morning:
        return l10n.greetingMorning;
      case GreetingType.afternoon:
        return l10n.greetingAfternoon;
      case GreetingType.evening:
        return l10n.greetingEvening;
      case GreetingType.night:
        return l10n.greetingNight;
    }
  }

  String _cleanName(AppLocalizations l10n, String? name) {
    if (name == null) return l10n.studentFallbackName;
    // Remove leading digits and hyphen: "230401010 - Ad Soyad" -> "Ad Soyad"
    final cleaned = name.replaceAll(RegExp(r'^\d+\s*-\s*'), '').trim();
    // Convert to Title Case (backend may return ALL CAPS)
    return _toTitleCase(cleaned);
  }

  String _toTitleCase(String text) {
    if (text.isEmpty) return text;
    return text.split(' ').map((word) {
      if (word.isEmpty) return word;
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    }).join(' ');
  }
}
