import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/theme_generator.dart';
import '../../../core/widgets/module_guard.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../data/repositories/curriculum_status_repository.dart';
import '../domain/entities/curriculum_status_entity.dart';
import 'widgets/curriculum_hero_card.dart';
import 'widgets/term_accordion_tile.dart';

class CurriculumStatusScreen extends ConsumerWidget {
  const CurriculumStatusScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final statusAsync = ref.watch(curriculumStatusStreamProvider);
    final isSyncing = statusAsync.isLoading;

    return ModuleGuard(
      moduleKey: 'curriculum_status',
      child: Scaffold(
        backgroundColor: theme.colorScheme.surfaceContainerLowest,
        appBar: AppBar(
          title: Text(l10n.curriculumStatusTitle),
          backgroundColor: theme.colorScheme.surface,
          foregroundColor: theme.colorScheme.onSurface,
          elevation: 0,
          actions: [
            if (isSyncing)
              Semantics(
                liveRegion: true,
                label: 'Müfredat bilgileri güncelleniyor',
                child: Padding(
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
              ),
            Semantics(
              button: true,
              label: l10n.curriculumLegendTitle,
              onTapHint: 'Lejantı açmak için çift dokunun',
              child: IconButton(
                icon: ExcludeSemantics(
                  child: Icon(Icons.info_outline,
                      color: theme.colorScheme.onSurface),
                ),
                onPressed: () => _showLegendBottomSheet(context),
                tooltip: l10n.curriculumLegendTitle,
              ),
            ),
          ],
        ),
        body: RefreshIndicator(
          onRefresh: () async =>
              ref.refresh(curriculumStatusStreamProvider.future),
          child: statusAsync.when(
            loading: () => Semantics(
                liveRegion: true,
                label: 'Müfredat durumu yükleniyor',
                child: const _CurriculumSkeletonView()),
            error: (err, _) => _CurriculumErrorView(
              message: l10n.curriculumLoadFailed,
              onRetry: () => ref.refresh(curriculumStatusStreamProvider),
            ),
            data: (entity) => _CurriculumContentView(entity: entity),
          ),
        ),
      ),
    );
  }
}

class _CurriculumContentView extends StatelessWidget {
  const _CurriculumContentView({required this.entity});

  final CurriculumStatusEntity entity;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    if (entity.terms.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 56),
          Icon(
            Icons.route_outlined,
            size: 52,
            color: theme.colorScheme.outline,
          ),
          const SizedBox(height: 12),
          Text(
            l10n.curriculumEmptyTitle,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.curriculumEmptySubtitle,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.appColors.textSecondary,
            ),
          ),
        ],
      );
    }

    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: CurriculumHeroCard(entity: entity),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          sliver: SliverList.builder(
            itemCount: entity.terms.length,
            itemBuilder: (context, index) {
              final term = entity.terms[index];
              return TermAccordionTile(
                term: term,
                initiallyExpanded: index == 0,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _CurriculumSkeletonView extends StatelessWidget {
  const _CurriculumSkeletonView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.outline.withValues(alpha: 0.15);

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          height: 170,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        const SizedBox(height: 12),
        for (int i = 0; i < 4; i++) ...[
          Container(
            height: 96,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(16),
            ),
            margin: const EdgeInsets.only(bottom: 12),
          ),
        ],
      ],
    );
  }
}

class _CurriculumErrorView extends StatelessWidget {
  const _CurriculumErrorView({
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(24),
      children: [
        const SizedBox(height: 64),
        Icon(Icons.error_outline, size: 52, color: theme.colorScheme.error),
        const SizedBox(height: 12),
        Text(
          message,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.error,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 18),
        Center(
          child: FilledButton(
            onPressed: onRetry,
            child: Text(l10n.retryLabel),
          ),
        ),
      ],
    );
  }
}

void _showLegendBottomSheet(BuildContext context) {
  final theme = Theme.of(context);
  final l10n = AppLocalizations.of(context)!;

  Widget item({
    required Color color,
    required IconData icon,
    required String label,
  }) {
    return Row(
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => Padding(
      padding: const EdgeInsets.all(16),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.curriculumLegendTitle,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 12),
            item(
              color: theme.appColors.success,
              icon: Icons.check_circle,
              label: l10n.curriculumStatusPassed,
            ),
            const SizedBox(height: 10),
            item(
              color: theme.colorScheme.error,
              icon: Icons.cancel,
              label: l10n.curriculumStatusFailed,
            ),
            const SizedBox(height: 10),
            item(
              color: theme.appColors.warning,
              icon: Icons.pending_actions,
              label: l10n.curriculumStatusActive,
            ),
            const SizedBox(height: 10),
            item(
              color: theme.colorScheme.primary,
              icon: Icons.verified_outlined,
              label: l10n.curriculumStatusExempt,
            ),
            const SizedBox(height: 10),
            item(
              color: theme.colorScheme.outline,
              icon: Icons.radio_button_unchecked,
              label: l10n.curriculumStatusNotTaken,
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    ),
  );
}
