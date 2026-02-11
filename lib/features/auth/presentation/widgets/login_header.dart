import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/config/tenant_config_provider.dart';

class LoginHeader extends ConsumerWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final screenSize = MediaQuery.of(context).size;
    final colorScheme = Theme.of(context).colorScheme;
    final tenantConfigAsync = ref.watch(tenantConfigProvider);
    final maxLogoHeight = screenSize.height * 0.30;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24),
      alignment: Alignment.center,
      child: tenantConfigAsync.when(
        data: (config) {
          final logoPath =
              config.branding.logoHorizontal ?? config.branding.logoSquare;

          if (logoPath != null) {
            return ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: maxLogoHeight,
                maxWidth: screenSize.width * 0.8,
              ),
              child: Image.asset(
                logoPath,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.school,
                    size: 80,
                    color: colorScheme.primary,
                  );
                },
              ),
            );
          }

          return Icon(
            Icons.school,
            size: 80,
            color: colorScheme.primary,
          );
        },
        loading: () => Icon(
          Icons.school,
          size: 80,
          color: colorScheme.primary,
        ),
        error: (_, __) => Icon(
          Icons.school,
          size: 80,
          color: colorScheme.primary,
        ),
      ),
    );
  }
}
