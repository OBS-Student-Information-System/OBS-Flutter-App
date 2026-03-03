import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../l10n/generated/app_localizations.dart';
import '../data/repositories/advisor_info_repository.dart';
import '../domain/entities/advisor_info_entity.dart';

class AdvisorInfoScreen extends ConsumerWidget {
  const AdvisorInfoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    final advisorFuture = ref.watch(advisorInfoFutureProvider);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: Text('Danışman Bilgileri'),
        elevation: 0,
        backgroundColor: theme.colorScheme.surface,
        foregroundColor: theme.colorScheme.onSurface,
      ),
      body: SafeArea(
        child: advisorFuture.when(
          data: (advisor) => _AdvisorProfileCard(advisor: advisor),
          loading: () => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircularProgressIndicator(),
                const SizedBox(height: 16),
                Text(l10n.loadingText),
              ],
            ),
          ),
          error: (error, _) => Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                error.toString(),
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

final advisorInfoFutureProvider =
    FutureProvider.autoDispose<AdvisorInfoEntity>((ref) async {
  final repo = ref.watch(advisorInfoRepositoryProvider);
  return repo.getAdvisorInfo();
});

class _AdvisorProfileCard extends StatelessWidget {
  const _AdvisorProfileCard({required this.advisor});

  final AdvisorInfoEntity advisor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final hasPhoto = advisor.fotoUrl.isNotEmpty;

    return Center(
      child: Card(
        elevation: 4,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipOval(
                child: SizedBox(
                  width: 96,
                  height: 96,
                  child: hasPhoto
                      ? Image.network(
                          advisor.fotoUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, _, __) => Icon(
                            Icons.person_outline,
                            size: 64,
                            color: theme.colorScheme.primary,
                          ),
                        )
                      : Icon(
                          Icons.person_outline,
                          size: 64,
                          color: theme.colorScheme.primary,
                        ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                advisor.adiSoyadi.isEmpty
                    ? 'Danışman atanmadı'
                    : advisor.adiSoyadi,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.onSurface,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              if (advisor.program.isNotEmpty || advisor.bolum.isNotEmpty)
                Text(
                  [
                    advisor.program,
                    advisor.bolum,
                    advisor.fakulte,
                  ].where((e) => e.isNotEmpty).join(' • '),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              const SizedBox(height: 16),
              _InfoRow(
                icon: Icons.phone_outlined,
                label: 'Telefon',
                value: advisor.telefon.isEmpty ? '-' : advisor.telefon,
              ),
              const SizedBox(height: 8),
              _InfoRow(
                icon: Icons.email_outlined,
                label: 'E-Posta',
                value: advisor.eposta.isEmpty ? '-' : advisor.eposta,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Icon(icon, size: 20, color: theme.colorScheme.primary),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
