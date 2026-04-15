import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/theme_generator.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/entities/curriculum_status_entity.dart';

class CurriculumHeroCard extends StatelessWidget {
  const CurriculumHeroCard({
    super.key,
    required this.entity,
  });

  final CurriculumStatusEntity entity;

  double _toNumber(String raw) {
    final normalized = raw.replaceAll(',', '.').trim();
    return double.tryParse(normalized) ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    final passedEcts = _toNumber(entity.overall.passedEcts);
    final targetEcts = _computeTargetEcts();
    final remainingEcts = math.max(0, targetEcts - passedEcts);
    final progress = targetEcts > 0
        ? (passedEcts / targetEcts).clamp(0.0, 1.0).toDouble()
        : 0.0;
    final progressPercent = (progress * 100).round();

    return MergeSemantics(
      child: Semantics(
        container: true,
        label:
            '${l10n.curriculumStatusTitle}. ${l10n.curriculumProgressPercent(progressPercent)}. '
            '${l10n.curriculumHeroPassedEcts}: ${entity.overall.passedEcts}. '
            '${l10n.curriculumHeroRemainingEcts}: ${remainingEcts.toStringAsFixed(0)}. '
            '${l10n.curriculumHeroGpa}: ${entity.overall.gpa}.',
        child: ExcludeSemantics(
          child: Container(
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: theme.colorScheme.outline.withValues(alpha: 0.8),
                width: 1,
              ),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
          Text(
            entity.studentName.isEmpty
                ? l10n.curriculumStatusTitle
                : entity.studentName,
            style: theme.textTheme.titleLarge?.copyWith(
              color: theme.colorScheme.onSurface,
              fontWeight: FontWeight.w800,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            entity.curriculumName,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.appColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.curriculumProgressLabel,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: theme.colorScheme.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                l10n.curriculumProgressPercent(progressPercent),
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progress,
            minHeight: 10,
            borderRadius: BorderRadius.circular(999),
            backgroundColor: theme.colorScheme.surfaceContainerHighest,
            valueColor: AlwaysStoppedAnimation<Color>(
              theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _MetricChip(
                      label: l10n.curriculumHeroPassedEcts,
                      value: entity.overall.passedEcts,
                      color: theme.appColors.success,
                    ),
                    _MetricChip(
                      label: l10n.curriculumHeroRemainingEcts,
                      value: remainingEcts.toStringAsFixed(0),
                      color: remainingEcts > 0
                          ? theme.appColors.warning
                          : theme.appColors.success,
                    ),
                    _MetricChip(
                      label: l10n.curriculumHeroGpa,
                      value: entity.overall.gpa,
                      color: theme.colorScheme.primary,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  double _computeTargetEcts() {
    double fromTermSummaries = 0;
    for (final term in entity.terms) {
      final ects = _toNumber(term.summary.termRequiredEcts);
      if (ects > 0) fromTermSummaries += ects;
    }
    if (fromTermSummaries > 0) return fromTermSummaries;

    final generalEcts = _toNumber(entity.overall.generalEcts);
    if (generalEcts > 0) return generalEcts;

    return 240;
  }
}

class _MetricChip extends StatelessWidget {
  const _MetricChip({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value.isEmpty ? '--' : value,
            style: theme.textTheme.titleSmall?.copyWith(
              color: theme.colorScheme.onSurface,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
