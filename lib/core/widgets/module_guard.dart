import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../config/tenant_config_provider.dart';

/// Guards a screen behind the module's `enabled` flag from tenant config.
///
/// Usage:
/// ```dart
/// ModuleGuard(
///   moduleKey: 'grades',
///   child: GradesScreenContent(),
/// )
/// ```
///
/// If the module is disabled (or missing from config), shows a centered
/// disabled message instead of the child.
class ModuleGuard extends ConsumerWidget {
  final String moduleKey;
  final Widget child;
  final Widget? disabledWidget;

  const ModuleGuard({
    super.key,
    required this.moduleKey,
    required this.child,
    this.disabledWidget,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final configAsync = ref.watch(tenantConfigProvider);

    return configAsync.when(
      data: (config) {
        final module = config.modules[moduleKey];
        final isEnabled = module?.enabled ?? true;

        if (isEnabled) return child;

        return disabledWidget ?? _DefaultDisabledView(moduleKey: moduleKey);
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, __) => child,
    );
  }
}

class _DefaultDisabledView extends StatelessWidget {
  final String moduleKey;

  const _DefaultDisabledView({required this.moduleKey});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Modül Devre Dışı')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.block, size: 64, color: theme.colorScheme.outline),
              const SizedBox(height: 16),
              Text(
                'Bu modül şu anda aktif değil.',
                style: theme.textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Yöneticinizle iletişime geçin.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// For checking module status without wrapping with a widget.
/// Useful for conditionally showing dashboard cards.
bool isModuleEnabled(TenantConfig config, String moduleKey) {
  return config.modules[moduleKey]?.enabled ?? false;
}
