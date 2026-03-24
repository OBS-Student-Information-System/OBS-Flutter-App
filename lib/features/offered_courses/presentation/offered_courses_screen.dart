import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/theme_generator.dart';
import '../../../core/widgets/module_guard.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../data/repositories/offered_courses_repository.dart';
import '../domain/entities/offered_course_entity.dart';
import 'controller/offered_courses_controller.dart';

class OfferedCoursesScreen extends ConsumerStatefulWidget {
  const OfferedCoursesScreen({super.key});

  @override
  ConsumerState<OfferedCoursesScreen> createState() =>
      _OfferedCoursesScreenState();
}

class _OfferedCoursesScreenState extends ConsumerState<OfferedCoursesScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final filterState = ref.watch(offeredCoursesFilterProvider);
    final listAsync = ref.watch(filteredOfferedCoursesProvider);
    final isSyncing = ref.watch(offeredCoursesStreamProvider).isLoading;

    if (_searchController.text != filterState.searchQuery) {
      _searchController.value = _searchController.value.copyWith(
        text: filterState.searchQuery,
        selection:
            TextSelection.collapsed(offset: filterState.searchQuery.length),
      );
    }

    return ModuleGuard(
      moduleKey: 'grades',
      child: Scaffold(
        backgroundColor: theme.colorScheme.surfaceContainerLow,
        body: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(offeredCoursesStreamProvider);
            await ref.read(offeredCoursesStreamProvider.future);
          },
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                backgroundColor: theme.colorScheme.surface,
                foregroundColor: theme.colorScheme.onSurface,
                title: Text(l10n.offeredCoursesTitle),
                actions: [
                  if (isSyncing)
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
              SliverPersistentHeader(
                pinned: true,
                delegate: _StickyFilterHeaderDelegate(
                  height: 118,
                  child: Container(
                    color: theme.colorScheme.surfaceContainerLow,
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
                    child: Column(
                      children: [
                        _SearchField(
                          controller: _searchController,
                          onChanged: (v) => ref
                              .read(offeredCoursesFilterProvider.notifier)
                              .setSearchQuery(v),
                          onClear: () => ref
                              .read(offeredCoursesFilterProvider.notifier)
                              .clearSearch(),
                        ),
                        const SizedBox(height: 10),
                        _ClassFilterChips(
                          selected: filterState.classFilter,
                          onSelected: (v) => ref
                              .read(offeredCoursesFilterProvider.notifier)
                              .setClassFilter(v),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              ...listAsync.when(
                loading: () =>
                    const [SliverToBoxAdapter(child: _SkeletonList())],
                error: (err, _) => [
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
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
                  )
                ],
                data: (courses) {
                  if (courses.isEmpty) {
                    return [
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: _EmptyState(
                          onClearSearch: () => ref
                              .read(offeredCoursesFilterProvider.notifier)
                              .clearSearch(),
                          canClear: filterState.searchQuery.isNotEmpty,
                        ),
                      )
                    ];
                  }
                  return [
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                      sliver: SliverList.separated(
                        itemCount: courses.length,
                        itemBuilder: (context, index) {
                          return _CourseTile(course: courses[index]);
                        },
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                      ),
                    )
                  ];
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SearchField extends ConsumerWidget {
  const _SearchField({
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final showClear = controller.text.isNotEmpty;

    return TextField(
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: l10n.offeredCoursesSearchHint,
        filled: true,
        fillColor: theme.colorScheme.surface,
        prefixIcon: Icon(Icons.search, color: theme.appColors.textSecondary),
        suffixIcon: showClear
            ? IconButton(
                icon: const Icon(Icons.close),
                onPressed: onClear,
                tooltip: l10n.offeredCoursesClearTooltip,
              )
            : null,
        contentPadding:
            const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

class _ClassFilterChips extends StatelessWidget {
  const _ClassFilterChips({
    required this.selected,
    required this.onSelected,
  });

  final OfferedClassFilter selected;
  final ValueChanged<OfferedClassFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final items = <(OfferedClassFilter, String)>[
      (OfferedClassFilter.all, l10n.offeredCoursesFilterAll),
      (OfferedClassFilter.class1, l10n.offeredCoursesFilterClass1),
      (OfferedClassFilter.class2, l10n.offeredCoursesFilterClass2),
      (OfferedClassFilter.class3, l10n.offeredCoursesFilterClass3),
      (OfferedClassFilter.class4, l10n.offeredCoursesFilterClass4),
    ];

    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          final (value, label) = items[index];
          final active = selected == value;
          return ChoiceChip(
            label: Text(label),
            selected: active,
            onSelected: (_) => onSelected(value),
            selectedColor: theme.colorScheme.primary,
            backgroundColor: theme.colorScheme.surface,
            labelStyle: theme.textTheme.labelMedium?.copyWith(
              color: active
                  ? theme.colorScheme.surface
                  : theme.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
            side: BorderSide(
              color: active
                  ? theme.colorScheme.primary
                  : theme.colorScheme.outlineVariant,
            ),
          );
        },
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemCount: items.length,
      ),
    );
  }
}

class _CourseTile extends StatelessWidget {
  const _CourseTile({required this.course});

  final OfferedCourseEntity course;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final isMandatory = course.isMandatory == true;
    final badgeBg = isMandatory
        ? theme.colorScheme.primary
        : theme.colorScheme.surfaceContainerHighest;
    final badgeFg =
        isMandatory ? theme.colorScheme.surface : theme.appColors.textSecondary;
    final ectsText = (course.ects ?? 0).toStringAsFixed(0);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Theme(
        data: theme.copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
          title: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      course.courseCode,
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontSize: 12,
                        color: theme.appColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      course.courseName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    l10n.offeredCoursesEctsLabel(ectsText),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: badgeBg,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      isMandatory
                          ? l10n.offeredCoursesMandatory
                          : l10n.offeredCoursesElective,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: badgeFg,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest
                    .withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _DetailChip(
                      label: l10n.offeredCoursesBranchLabel(course.branch)),
                  _DetailChip(
                    label: l10n.offeredCoursesHoursLabel(
                      '${course.tHours ?? 0}',
                      '${course.uHours ?? 0}',
                      '${course.lHours ?? 0}',
                    ),
                  ),
                  _DetailChip(
                    label: l10n.offeredCoursesCreditLabel(
                      (course.credit ?? 0)
                          .toStringAsFixed(1)
                          .replaceAll('.0', ''),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailChip extends StatelessWidget {
  const _DetailChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: theme.textTheme.bodySmall?.copyWith(
          fontWeight: FontWeight.w600,
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.onClearSearch,
    required this.canClear,
  });

  final VoidCallback onClearSearch;
  final bool canClear;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 80,
              color: theme.colorScheme.outline,
            ),
            const SizedBox(height: 12),
            Text(
              l10n.offeredCoursesEmptyTitle,
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.offeredCoursesEmptySubtitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.appColors.textSecondary,
              ),
            ),
            const SizedBox(height: 16),
            if (canClear)
              OutlinedButton.icon(
                onPressed: onClearSearch,
                icon: const Icon(Icons.clear),
                label: Text(l10n.offeredCoursesClearSearchButton),
              ),
          ],
        ),
      ),
    );
  }
}

class _SkeletonList extends StatefulWidget {
  const _SkeletonList();

  @override
  State<_SkeletonList> createState() => _SkeletonListState();
}

class _SkeletonListState extends State<_SkeletonList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: Column(
            children: List.generate(6, (index) {
              return Container(
                height: 92,
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    begin: Alignment(-1 + (_controller.value * 2), -0.2),
                    end: Alignment(1 + (_controller.value * 2), 0.2),
                    colors: [
                      theme.colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.45),
                      theme.colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.85),
                      theme.colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.45),
                    ],
                  ),
                ),
              );
            }),
          ),
        );
      },
    );
  }
}

class _StickyFilterHeaderDelegate extends SliverPersistentHeaderDelegate {
  const _StickyFilterHeaderDelegate({
    required this.height,
    required this.child,
  });

  final double height;
  final Widget child;

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return child;
  }

  @override
  bool shouldRebuild(covariant _StickyFilterHeaderDelegate oldDelegate) {
    return oldDelegate.height != height || oldDelegate.child != child;
  }
}
