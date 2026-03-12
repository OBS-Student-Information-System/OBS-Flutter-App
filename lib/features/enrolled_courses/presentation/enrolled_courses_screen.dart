import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/theme_generator.dart';
import '../../../../core/widgets/module_guard.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../grades/presentation/controller/grades_controller.dart';
import '../data/repositories/enrolled_courses_repository.dart';
import '../domain/entities/enrolled_course_entity.dart';
import 'controller/enrolled_courses_controller.dart';

class EnrolledCoursesScreen extends ConsumerWidget {
  const EnrolledCoursesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    final selectedTermId = ref.watch(enrolledSelectedTermProvider);
    final termsAsync = ref.watch(availableTermsProvider);
    final coursesAsync =
        ref.watch(enrolledCoursesStreamProvider(termId: selectedTermId));

    return ModuleGuard(
      moduleKey: 'grades',
      child: Scaffold(
        backgroundColor: theme.colorScheme.surfaceContainerLow,
        appBar: AppBar(
          title: Text(l10n.enrolledCoursesTitle),
          backgroundColor: theme.colorScheme.surface,
          foregroundColor: theme.colorScheme.onSurface,
          elevation: 0,
          actions: [
            coursesAsync.when(
              data: (list) => const SizedBox.shrink(),
              error: (_, __) => const SizedBox.shrink(),
              loading: () => Padding(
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
            IconButton(
              icon: const Icon(Icons.info_outline),
              onPressed: () => _showLegendSheet(context, l10n, theme),
            ),
          ],
        ),
        body: Column(
          children: [
            _TermSelectorBar(
              termsAsync: termsAsync,
              selectedTermId: selectedTermId,
              onSelected: (id) =>
                  ref.read(enrolledSelectedTermProvider.notifier).state = id,
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  ref.invalidate(
                      enrolledCoursesStreamProvider(termId: selectedTermId));
                  await ref.read(
                      enrolledCoursesStreamProvider(termId: selectedTermId)
                          .future);
                },
                child: coursesAsync.when(
                  loading: () => _SkeletonList(theme: theme),
                  error: (err, _) => Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        err.toString(),
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.error,
                        ),
                      ),
                    ),
                  ),
                  data: (list) {
                    if (list.isEmpty) {
                      return _EmptyState(theme: theme, l10n: l10n);
                    }
                    return _EnrolledCoursesContent(
                      courses: list,
                      theme: theme,
                      l10n: l10n,
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TermSelectorBar extends StatelessWidget {
  const _TermSelectorBar({
    required this.termsAsync,
    required this.selectedTermId,
    required this.onSelected,
  });

  final AsyncValue<List<Map<String, String>>> termsAsync;
  final String? selectedTermId;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return termsAsync.when(
      loading: () => const LinearProgressIndicator(minHeight: 2),
      error: (_, __) => const SizedBox.shrink(),
      data: (terms) {
        if (terms.isEmpty) return const SizedBox.shrink();

        String? currentId = selectedTermId ?? terms.first['term_id'];

        if (selectedTermId == null && terms.isNotEmpty) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            onSelected(terms.first['term_id']);
          });
        }

        final currentName = terms.firstWhere(
              (t) => t['term_id'] == currentId,
              orElse: () => terms.first,
            )['term_name'] ??
            '';

        return Material(
          color: theme.colorScheme.surface,
          elevation: 1,
          child: InkWell(
            onTap: () => _showTermBottomSheet(
              context: context,
              theme: theme,
              l10n: l10n,
              terms: terms,
              selectedId: currentId,
              onSelected: onSelected,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Icon(Icons.calendar_month,
                      size: 20, color: theme.colorScheme.primary),
                  const SizedBox(width: 12),
                  Text(
                    l10n.termLabel,
                    style: theme.textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: theme.appColors.textSecondary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      currentName,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.onSurface,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(Icons.expand_more,
                      size: 20, color: theme.appColors.textSecondary),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _EnrolledCoursesContent extends StatelessWidget {
  const _EnrolledCoursesContent({
    required this.courses,
    required this.theme,
    required this.l10n,
  });

  final List<EnrolledCourseEntity> courses;
  final ThemeData theme;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final totalCourses = courses.length;
    final totalCredits =
        courses.fold<double>(0, (sum, c) => sum + (c.credit ?? 0).toDouble());
    final totalEcts =
        courses.fold<double>(0, (sum, c) => sum + (c.ects ?? 0).toDouble());

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: courses.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return _HeroSummaryCard(
            totalCourses: totalCourses,
            totalCredits: totalCredits,
            totalEcts: totalEcts,
            theme: theme,
            l10n: l10n,
          );
        }
        final course = courses[index - 1];
        return _CourseTile(
          course: course,
          theme: theme,
          l10n: l10n,
        );
      },
    );
  }
}

class _HeroSummaryCard extends StatelessWidget {
  const _HeroSummaryCard({
    required this.totalCourses,
    required this.totalCredits,
    required this.totalEcts,
    required this.theme,
    required this.l10n,
  });

  final int totalCourses;
  final double totalCredits;
  final double totalEcts;
  final ThemeData theme;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    const radius = 24.0;

    TextStyle labelStyle() => theme.textTheme.bodySmall!.copyWith(
          color: theme.appColors.textSecondary,
          fontWeight: FontWeight.w600,
        );

    TextStyle valueStyle() => theme.textTheme.headlineSmall!.copyWith(
          fontWeight: FontWeight.bold,
          color: theme.colorScheme.primary,
        );

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: theme.shadowColor.withValues(alpha: 0.04),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.enrolledCoursesTotalCourses, style: labelStyle()),
                const SizedBox(height: 4),
                Text('$totalCourses', style: valueStyle()),
              ],
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.enrolledCoursesTotalCredits, style: labelStyle()),
                const SizedBox(height: 4),
                Text(
                  totalCredits.toStringAsFixed(1).replaceAll('.0', ''),
                  style: valueStyle(),
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.enrolledCoursesTotalEcts, style: labelStyle()),
                const SizedBox(height: 4),
                Text(
                  totalEcts.toStringAsFixed(1).replaceAll('.0', ''),
                  style: valueStyle(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CourseTile extends StatelessWidget {
  const _CourseTile({
    required this.course,
    required this.theme,
    required this.l10n,
  });

  final EnrolledCourseEntity course;
  final ThemeData theme;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final status = course.statusText.toLowerCase();
    final grade = course.grade;

    final bool isPassed =
        grade != '-' && grade.isNotEmpty && !grade.contains('-') ||
            status.contains('geç') ||
            status.contains('basarili') ||
            status.contains('başarılı');
    final bool isFailed = status.contains('kald') ||
        status.contains('basarisiz') ||
        status.contains('başarısız');
    final Color borderColor = isPassed
        ? theme.appColors.success
        : isFailed
            ? theme.colorScheme.error
            : theme.colorScheme.tertiary;

    final bool isMandatory = course.isMandatory == true;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border(
          left: BorderSide(color: borderColor, width: 4),
        ),
        color: theme.cardTheme.color ?? theme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: theme.shadowColor.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Theme(
        data: theme.copyWith(
          dividerColor: Colors.transparent,
          splashColor: Colors.transparent,
          hoverColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          childrenPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          course.courseName,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Text(
                              course.courseCode,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.appColors.textSecondary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 8),
                            _PillChip(
                              label: isMandatory
                                  ? l10n.enrolledCoursesMandatoryLabel
                                  : l10n.enrolledCoursesElectiveLabel,
                              backgroundColor: isMandatory
                                  ? theme.colorScheme.primary
                                      .withValues(alpha: 0.1)
                                  : theme.colorScheme.surfaceContainerHighest,
                              textColor: isMandatory
                                  ? theme.colorScheme.primary
                                  : theme.appColors.textSecondary,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (grade != '-' && grade.isNotEmpty)
                    _PillChip(
                      label: grade,
                      backgroundColor:
                          theme.colorScheme.primary.withValues(alpha: 0.1),
                      textColor: theme.colorScheme.primary,
                    ),
                ],
              ),
            ],
          ),
          children: [
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.school,
                    size: 18, color: theme.colorScheme.secondary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    course.instructor,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.appColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _InfoChip(
                  label: 'Kredi',
                  value: (course.credit ?? 0).toString().replaceAll('.0', ''),
                  theme: theme,
                ),
                _InfoChip(
                  label: 'AKTS',
                  value: (course.ects ?? 0).toString().replaceAll('.0', ''),
                  theme: theme,
                ),
                _InfoChip(
                  label: 'T+U',
                  value: course.tU,
                  theme: theme,
                ),
                _InfoChip(
                  label: 'Sınıf',
                  value: course.classYear,
                  theme: theme,
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (grade == '-' || grade.isEmpty)
              Text(
                l10n.enrolledCoursesGradeNotEntered,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontStyle: FontStyle.italic,
                  color: theme.appColors.textSecondary,
                ),
              )
            else
              Text(
                course.statusText,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: isFailed
                      ? theme.colorScheme.error
                      : theme.appColors.textSecondary,
                ),
              ),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }
}

class _PillChip extends StatelessWidget {
  const _PillChip({
    required this.label,
    required this.backgroundColor,
    required this.textColor,
  });

  final String label;
  final Color backgroundColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({
    required this.label,
    required this.value,
    required this.theme,
  });

  final String label;
  final String value;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.appColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            value,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _SkeletonList extends StatelessWidget {
  const _SkeletonList({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final baseColor = theme.colorScheme.surfaceContainerHighest;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 6,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            height: 96,
            decoration: BoxDecoration(
              color: baseColor,
              borderRadius: BorderRadius.circular(24),
            ),
          );
        }
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          height: 80,
          decoration: BoxDecoration(
            color: baseColor,
            borderRadius: BorderRadius.circular(12),
          ),
        );
      },
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.theme, required this.l10n});

  final ThemeData theme;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(32),
      children: [
        const SizedBox(height: 32),
        Icon(
          Icons.playlist_remove,
          size: 80,
          color: theme.colorScheme.outline.withValues(alpha: 0.5),
        ),
        const SizedBox(height: 24),
        Text(
          l10n.enrolledCoursesEmpty,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.appColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

void _showTermBottomSheet({
  required BuildContext context,
  required ThemeData theme,
  required AppLocalizations l10n,
  required List<Map<String, String>> terms,
  required String? selectedId,
  required ValueChanged<String?> onSelected,
}) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: theme.colorScheme.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      return SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: theme.colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text(
                    l10n.termLabel,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: terms.length,
                itemBuilder: (context, index) {
                  final term = terms[index];
                  final id = term['term_id'];
                  final name = term['term_name'] ?? '';
                  final isSelected = id == selectedId;
                  return ListTile(
                    title: Text(name),
                    trailing: isSelected
                        ? Icon(Icons.check, color: theme.colorScheme.primary)
                        : null,
                    onTap: () {
                      onSelected(id);
                      Navigator.of(context).pop();
                    },
                  );
                },
              ),
            ),
          ],
        ),
      );
    },
  );
}

void _showLegendSheet(
  BuildContext context,
  AppLocalizations l10n,
  ThemeData theme,
) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: theme.colorScheme.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      return SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.outlineVariant,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              Text(
                l10n.enrolledCoursesLegendTitle,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                l10n.enrolledCoursesLegendBody,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.appColors.textSecondary,
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      );
    },
  );
}
