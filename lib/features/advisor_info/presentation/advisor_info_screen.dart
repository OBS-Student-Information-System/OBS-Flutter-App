import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../l10n/generated/app_localizations.dart';
import '../../schedule/domain/schedule_model.dart';
import '../../schedule/presentation/schedule_screen.dart';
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
              _AdvisorAvatar(advisor: advisor),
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
              if (advisor.telefon.isNotEmpty) ...[
                _InfoRow(
                  icon: Icons.phone_outlined,
                  label: 'Telefon',
                  value: advisor.telefon,
                  onTap: () => _launchUri(Uri.parse('tel:${advisor.telefon}')),
                ),
                const SizedBox(height: 8),
              ],
              if (advisor.eposta.isNotEmpty)
                _InfoRow(
                  icon: Icons.email_outlined,
                  label: 'E-Posta',
                  value: advisor.eposta,
                  onTap: () => _launchUri(Uri.parse('mailto:${advisor.eposta}')),
                ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  icon: const Text('📅'),
                  label: const Text('Ders Programını Gör'),
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      builder: (ctx) => const _AdvisorScheduleSheet(),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AdvisorAvatar extends StatelessWidget {
  const _AdvisorAvatar({required this.advisor});

  final AdvisorInfoEntity advisor;

  String _initialsFromName(String name) {
    if (name.trim().isEmpty) return '?';
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length == 1) {
      return parts.first.characters.take(2).toString().toUpperCase();
    }
    final first = parts.first.characters.first.toString();
    final last = parts.last.characters.first.toString();
    return (first + last).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final initials = _initialsFromName(advisor.adiSoyadi);

    Widget fallback = CircleAvatar(
      radius: 48,
      backgroundColor: theme.colorScheme.primary,
      child: Text(
        initials,
        style: theme.textTheme.headlineSmall?.copyWith(
          color: theme.colorScheme.onPrimary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );

    if (advisor.fotoUrl.isEmpty) {
      return fallback;
    }

    return ClipOval(
      child: SizedBox(
        width: 96,
        height: 96,
        child: Image.network(
          advisor.fotoUrl,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => fallback,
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
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6.0),
        child: Row(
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
        ),
      ),
    );
  }
}

class _AdvisorScheduleSheet extends StatelessWidget {
  const _AdvisorScheduleSheet();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return SafeArea(
      top: false,
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.75,
        child: DefaultTabController(
          length: 5,
          child: Column(
            children: [
              const SizedBox(height: 8),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: theme.dividerColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                l10n.scheduleTitle,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Consumer(
                builder: (context, ref, _) {
                  final scheduleAsync = ref.watch(advisorScheduleProvider);
                  final dayNames = [
                    l10n.dayMon,
                    l10n.dayTue,
                    l10n.dayWed,
                    l10n.dayThu,
                    l10n.dayFri,
                  ];
                  final days = ['1', '2', '3', '4', '5'];

                  return Expanded(
                    child: scheduleAsync.when(
                      loading: () => const Center(
                        child: CircularProgressIndicator(),
                      ),
                      error: (err, _) => Center(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Text(
                            l10n.errorWithDetail(err.toString()),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                      data: (schedule) {
                        return Column(
                          children: [
                            TabBar(
                              isScrollable: false,
                              labelColor: theme.colorScheme.primary,
                              unselectedLabelColor:
                                  theme.colorScheme.onSurfaceVariant,
                              tabs: dayNames
                                  .map((d) => Tab(text: d))
                                  .toList(),
                            ),
                            Expanded(
                              child: TabBarView(
                                children: days.map<Widget>((dayKey) {
                                  final lessons =
                                      schedule[dayKey] ?? <ScheduleLesson>[];
                                  final now = DateTime.now();
                                  final todayIndex = now.weekday - 1;
                                  final isToday =
                                      (todayIndex >= 0 && todayIndex <= 4) &&
                                          (int.tryParse(dayKey) ==
                                              now.weekday);
                                  final dayIndex = days.indexOf(dayKey);
                                  final dayLabel = dayNames[dayIndex];

                                  return ScheduleDayList(
                                    lessons: lessons,
                                    isToday: isToday,
                                    dayLabel: dayLabel,
                                  );
                                }).toList(),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Future<void> _launchUri(Uri uri) async {
  try {
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      // swallow silently; UX-wise sadece tıklamaya tepki vermemek yeterli
    }
  } catch (_) {
    // ignore failures
  }
}
