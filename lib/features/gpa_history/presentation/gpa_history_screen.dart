import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/theme_generator.dart';
import '../../../../core/widgets/module_guard.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../data/repositories/gpa_history_repository.dart';
import '../domain/entities/gpa_term_entity.dart';

/// Son tamamlanmış dönem (AGNO > 0). Devam eden dönem 0 olduğu için Hero/grafikte bunu kullanıyoruz.
GpaTermEntity? _lastCompletedTerm(List<GpaTermEntity> terms) {
  for (int i = terms.length - 1; i >= 0; i--) {
    if (terms[i].agno > 0) return terms[i];
  }
  return null;
}

/// Grafikte sadece tamamlanmış dönemleri göster (0’a düşmesin).
List<GpaTermEntity> _completedTermsForChart(List<GpaTermEntity> terms) {
  return terms.where((t) => t.agno > 0 || t.yano > 0).toList();
}

/// X ekseni için kısa etiket: "2024-2025 Güz" -> "25 Güz"
String _shortTermLabel(String termName) {
  if (termName.length <= 10) return termName;
  final match = RegExp(r'^\d{4}-(\d{2})\d{2}\s+(.+)$').firstMatch(termName);
  if (match != null) {
    return '${match.group(1)} ${match.group(2)?.trim() ?? ''}'.trim();
  }
  return termName.length > 10 ? '${termName.substring(0, 8)}…' : termName;
}

class GpaHistoryScreen extends ConsumerWidget {
  const GpaHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final streamAsync = ref.watch(gpaHistoryStreamProvider);

    return ModuleGuard(
      moduleKey: 'grades',
      child: Scaffold(
        backgroundColor: theme.colorScheme.surfaceContainerLow,
        appBar: AppBar(
          title: Text(l10n.gpaHistoryTitle),
          backgroundColor: theme.colorScheme.surface,
          foregroundColor: theme.colorScheme.onSurface,
          elevation: 0,
          actions: [
            if (streamAsync.isLoading &&
                streamAsync.hasValue &&
                streamAsync.value!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Center(
                  child: SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
              ),
          ],
        ),
        body: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(gpaHistoryStreamProvider);
            await ref.read(gpaHistoryStreamProvider.future);
          },
          child: streamAsync.when(
            data: (list) {
              if (list.isEmpty) {
                return _EmptyState(l10n: l10n, theme: theme);
              }
              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _HeroCard(terms: list, theme: theme, l10n: l10n),
                    const SizedBox(height: 16),
                    _ChartCard(terms: list, theme: theme, l10n: l10n),
                    const SizedBox(height: 16),
                    _TermsList(terms: list, theme: theme, l10n: l10n),
                  ],
                ),
              );
            },
            loading: () => const _SkeletonLoading(),
            error: (err, _) => Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline,
                        size: 48, color: theme.colorScheme.error),
                    const SizedBox(height: 16),
                    Text(
                      err.toString(),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(color: theme.colorScheme.error),
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: () => ref.invalidate(gpaHistoryStreamProvider),
                      child: Text(l10n.retryLabel),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.l10n, required this.theme});

  final AppLocalizations l10n;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const SizedBox(height: 48),
        Icon(
          Icons.school_outlined,
          size: 80,
          color: theme.colorScheme.outline.withValues(alpha: 0.5),
        ),
        const SizedBox(height: 24),
        Text(
          l10n.gpaHistoryEmpty,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.appColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard(
      {required this.terms, required this.theme, required this.l10n});

  final List<GpaTermEntity> terms;
  final ThemeData theme;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final latest = _lastCompletedTerm(terms);
    final completed = terms.where((t) => t.agno > 0).toList();
    final prevAgno =
        completed.length >= 2 ? completed[completed.length - 2].agno : null;
    double? trend;
    if (latest != null && prevAgno != null && latest.agno > 0 && prevAgno > 0) {
      trend = latest.agno - prevAgno;
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: theme.colorScheme.primary.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.gpaHistoryAgnoLabel,
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.appColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                latest != null ? latest.agno.toStringAsFixed(2) : '—',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.primary,
                ),
              ),
              if (trend != null && trend != 0) ...[
                const SizedBox(width: 8),
                Text(
                  trend > 0
                      ? l10n.gpaHistoryTrendUp(trend.toStringAsFixed(2))
                      : l10n.gpaHistoryTrendDown(trend.toStringAsFixed(2)),
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: trend > 0
                        ? theme.appColors.success
                        : theme.colorScheme.error,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _ChartCard extends StatelessWidget {
  const _ChartCard(
      {required this.terms, required this.theme, required this.l10n});

  final List<GpaTermEntity> terms;
  final ThemeData theme;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final chartTerms = _completedTermsForChart(terms);
    if (chartTerms.isEmpty) return const SizedBox.shrink();

    final spotsAgno = <FlSpot>[];
    final spotsYano = <FlSpot>[];
    for (int i = 0; i < chartTerms.length; i++) {
      final t = chartTerms[i];
      spotsAgno.add(FlSpot(i.toDouble(), t.agno));
      spotsYano.add(FlSpot(i.toDouble(), t.yano));
    }

    final minY = 0.0;
    final maxY = 4.0;
    final maxX = (chartTerms.length - 1).clamp(0, 20).toDouble();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: theme.shadowColor.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 220,
            child: LineChart(
              LineChartData(
                minX: 0,
                maxX: maxX,
                minY: minY,
                maxY: maxY,
                gridData: FlGridData(show: false),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 28,
                      getTitlesWidget: (value, meta) => Text(
                        value.toStringAsFixed(1),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.appColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 32,
                      interval: 1,
                      getTitlesWidget: (value, meta) {
                        final idx = value.toInt();
                        if (idx >= 0 && idx < chartTerms.length) {
                          final label =
                              _shortTermLabel(chartTerms[idx].termName);
                          return Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text(
                              label,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.appColors.textSecondary,
                                fontSize: 10,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                            ),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                  topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false)),
                ),
                borderData: FlBorderData(show: false),
                lineTouchData: LineTouchData(
                  touchTooltipData: LineTouchTooltipData(
                    getTooltipItems: (touchedSpots) => touchedSpots
                        .map((s) {
                          final idx = s.x.toInt();
                          if (idx >= 0 && idx < chartTerms.length) {
                            final t = chartTerms[idx];
                            return LineTooltipItem(
                              '${t.termName}\nAGNO: ${t.agno.toStringAsFixed(2)}  YANO: ${t.yano.toStringAsFixed(2)}',
                              theme.textTheme.bodySmall!.copyWith(
                                color: theme.colorScheme.onSurface,
                              ),
                            );
                          }
                          return null;
                        })
                        .whereType<LineTooltipItem>()
                        .toList(),
                  ),
                ),
                lineBarsData: [
                  LineChartBarData(
                    spots: spotsAgno,
                    isCurved: true,
                    color: theme.colorScheme.primary,
                    barWidth: 3,
                    isStrokeCapRound: true,
                    dotData: const FlDotData(show: true),
                    belowBarData: BarAreaData(show: false),
                  ),
                  LineChartBarData(
                    spots: spotsYano,
                    isCurved: true,
                    color: theme.colorScheme.outline,
                    barWidth: 1.5,
                    isStrokeCapRound: true,
                    dashArray: [4, 4],
                    dotData: const FlDotData(show: true),
                    belowBarData: BarAreaData(show: false),
                  ),
                ],
              ),
              duration: const Duration(milliseconds: 200),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _LegendDot(color: theme.colorScheme.primary),
              const SizedBox(width: 4),
              Text(l10n.gpaHistoryAgnoLabel, style: theme.textTheme.labelSmall),
              const SizedBox(width: 16),
              _LegendDot(color: theme.colorScheme.outline, dashed: true),
              const SizedBox(width: 4),
              Text(l10n.gpaHistoryYanoLabel, style: theme.textTheme.labelSmall),
            ],
          ),
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, this.dashed = false});

  final Color color;
  final bool dashed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 12,
      height: 4,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}

class _TermsList extends StatelessWidget {
  const _TermsList(
      {required this.terms, required this.theme, required this.l10n});

  final List<GpaTermEntity> terms;
  final ThemeData theme;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.gpaHistoryTitle,
          style: theme.textTheme.titleSmall?.copyWith(
            color: theme.appColors.textSecondary,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Material(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          elevation: 0,
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: terms.length,
            separatorBuilder: (_, __) => Divider(
                height: 1,
                color: theme.colorScheme.outline.withValues(alpha: 0.2)),
            itemBuilder: (context, index) {
              final t = terms[index];
              return ExpansionTile(
                tilePadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                title: Row(
                  children: [
                    Expanded(
                      child: Text(
                        t.termName,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                    ),
                    Text(
                      'YANO: ${t.yano.toStringAsFixed(2)}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.appColors.textSecondary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'AGNO: ${t.agno.toStringAsFixed(2)}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                children: [
                  Row(
                    children: [
                      _DetailChip(
                        label: l10n.gpaHistoryCoursesLabel,
                        value: '${t.totalCourses}',
                        theme: theme,
                      ),
                      const SizedBox(width: 12),
                      _DetailChip(
                        label: l10n.gpaHistoryCreditsLabel,
                        value: '${t.totalCredits}',
                        theme: theme,
                      ),
                      const SizedBox(width: 12),
                      _DetailChip(
                        label: l10n.gpaHistoryEctsLabel,
                        value: '${t.totalEcts}',
                        theme: theme,
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _DetailChip extends StatelessWidget {
  const _DetailChip(
      {required this.label, required this.value, required this.theme});

  final String label;
  final String value;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.appColors.textSecondary,
            ),
          ),
          Text(
            value,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

class _SkeletonLoading extends StatelessWidget {
  const _SkeletonLoading();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final shimmer = theme.colorScheme.outline.withValues(alpha: 0.15);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          height: 100,
          decoration: BoxDecoration(
            color: shimmer,
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          height: 220,
          decoration: BoxDecoration(
            color: shimmer,
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        const SizedBox(height: 16),
        for (int i = 0; i < 4; i++) ...[
          Container(
            height: 56,
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: shimmer,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ],
      ],
    );
  }
}
