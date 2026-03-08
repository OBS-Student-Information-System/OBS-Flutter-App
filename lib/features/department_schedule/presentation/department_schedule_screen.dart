import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/theme_generator.dart';
import '../../../../core/widgets/module_guard.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../grades/presentation/controller/grades_controller.dart';
import '../data/repositories/department_schedule_repository.dart';
import '../domain/entities/department_schedule_entity.dart';
import '../domain/entities/department_schedule_lesson_entity.dart';

/// Selected term for department schedule (null = backend default).
final selectedDepartmentScheduleTermProvider =
    StateProvider<String?>((ref) => null);

class DepartmentScheduleScreen extends ConsumerWidget {
  const DepartmentScheduleScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final selectedTermId = ref.watch(selectedDepartmentScheduleTermProvider);
    final termsAsync = ref.watch(availableTermsProvider);
    final scheduleAsync =
        ref.watch(departmentScheduleStreamProvider(selectedTermId));

    return ModuleGuard(
      moduleKey: 'schedule',
      child: Scaffold(
        backgroundColor: theme.colorScheme.surfaceContainerLow,
        appBar: AppBar(
          title: Text(l10n.departmentScheduleTitle),
          backgroundColor: theme.colorScheme.surface,
          foregroundColor: theme.colorScheme.onSurface,
          elevation: 0,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(48),
            child: _TermDropdown(
              termsAsync: termsAsync,
              selectedTermId: selectedTermId,
              onChanged: (id) {
                ref
                    .read(selectedDepartmentScheduleTermProvider.notifier)
                    .state = id;
              },
            ),
          ),
        ),
        body: scheduleAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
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
                    onPressed: () => ref.invalidate(
                        departmentScheduleStreamProvider(selectedTermId)),
                    child: Text(l10n.retryLabel),
                  ),
                ],
              ),
            ),
          ),
          data: (data) {
            final classLabels = data.keys.toList();
            if (classLabels.isEmpty) {
              return Center(
                child: Text(
                  l10n.noClassToday,
                  style: theme.textTheme.bodyLarge
                      ?.copyWith(color: theme.appColors.textSecondary),
                ),
              );
            }
            return _ScheduleTabs(
              data: data,
              classLabels: classLabels,
            );
          },
        ),
      ),
    );
  }
}

List<String> _dayNames(AppLocalizations l10n) => [
      l10n.dayMon,
      l10n.dayTue,
      l10n.dayWed,
      l10n.dayThu,
      l10n.dayFri,
    ];

class _ScheduleTabs extends StatefulWidget {
  const _ScheduleTabs({
    required this.data,
    required this.classLabels,
  });

  final DepartmentScheduleEntity data;
  final List<String> classLabels;

  @override
  State<_ScheduleTabs> createState() => _ScheduleTabsState();
}

class _ScheduleTabsState extends State<_ScheduleTabs>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController =
        TabController(length: widget.classLabels.length, vsync: this);
  }

  @override
  void didUpdateWidget(_ScheduleTabs oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.classLabels.length != widget.classLabels.length) {
      _tabController.dispose();
      _tabController =
          TabController(length: widget.classLabels.length, vsync: this);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        Container(
          color: theme.colorScheme.surface,
          child: TabBar(
            controller: _tabController,
            isScrollable: true,
            tabs: widget.classLabels.map((label) => Tab(text: label)).toList(),
            indicatorColor: theme.colorScheme.primary,
            labelColor: theme.colorScheme.primary,
            unselectedLabelColor: theme.appColors.textSecondary,
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: widget.classLabels.map((classLabel) {
              final dayMap = widget.data[classLabel] ?? {};
              return _ClassScheduleList(
                dayMap: dayMap,
                dayNames: _dayNames(l10n),
                theme: theme,
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _TermDropdown extends StatelessWidget {
  const _TermDropdown({
    required this.termsAsync,
    required this.selectedTermId,
    required this.onChanged,
  });

  final AsyncValue<List<Map<String, String>>> termsAsync;
  final String? selectedTermId;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return termsAsync.when(
      data: (terms) {
        if (terms.isEmpty) return const SizedBox.shrink();

        final currentId = selectedTermId ?? terms.first['term_id'];
        if (selectedTermId == null && terms.isNotEmpty) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            onChanged(terms.first['term_id']);
          });
        }

        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Row(
            children: [
              Text(
                l10n.termLabel,
                style: theme.textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: theme.colorScheme.primary.withValues(alpha: 0.3),
                    ),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: currentId,
                      isExpanded: true,
                      items: terms
                          .map((t) => DropdownMenuItem<String>(
                                value: t['term_id'],
                                child: Text(
                                  t['term_name'] ?? '',
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ))
                          .toList(),
                      onChanged: (id) => onChanged(id),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
      loading: () => const Padding(
        padding: EdgeInsets.all(16),
        child: SizedBox(
          height: 24,
          width: 24,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      ),
      error: (_, __) => const SizedBox.shrink(),
    );
  }
}

class _ClassScheduleList extends StatelessWidget {
  const _ClassScheduleList({
    required this.dayMap,
    required this.dayNames,
    required this.theme,
  });

  final Map<String, List<DepartmentScheduleLessonEntity>> dayMap;
  final List<String> dayNames;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final days = ['1', '2', '3', '4', '5'];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: days.length,
      itemBuilder: (context, index) {
        final dayKey = days[index];
        final dayName = index < dayNames.length ? dayNames[index] : dayKey;
        final lessons = dayMap[dayKey] ?? [];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 8),
              child: Text(
                dayName,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
            if (lessons.isEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Text(
                  '—',
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: theme.appColors.textSecondary),
                ),
              )
            else
              ...lessons.map((lesson) => _LessonCard(lesson: lesson)),
            const SizedBox(height: 8),
          ],
        );
      },
    );
  }
}

class _LessonCard extends StatelessWidget {
  const _LessonCard({required this.lesson});

  final DepartmentScheduleLessonEntity lesson;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accentColor =
        lesson.isPractice ? theme.appColors.success : theme.colorScheme.primary;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.cardTheme.color ?? theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: theme.shadowColor.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border(
          left: BorderSide(color: accentColor, width: 4),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 50,
            child: Text(
              lesson.time.split('-').first.trim(),
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  lesson.name,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSurface,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (lesson.code.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    lesson.code,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.appColors.textSecondary,
                    ),
                  ),
                ],
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.location_on,
                        size: 14, color: theme.colorScheme.secondary),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        lesson.location,
                        style: theme.textTheme.bodySmall
                            ?.copyWith(color: theme.appColors.textSecondary),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                Text(
                  lesson.lecturer,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.appColors.textDisabled,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
