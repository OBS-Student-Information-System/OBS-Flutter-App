import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../data/schedule_repository.dart';
import '../../../../core/theme/theme_generator.dart';
import '../../../../core/widgets/module_guard.dart';
import '../domain/schedule_model.dart';

class ScheduleScreen extends ConsumerStatefulWidget {
  const ScheduleScreen({super.key});

  @override
  ConsumerState<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends ConsumerState<ScheduleScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<String> _days = ['1', '2', '3', '4', '5']; // Mon-Fri

  @override
  void initState() {
    super.initState();
    // Auto-select today
    final now = DateTime.now();
    int initialIndex = now.weekday - 1; // Mon=1 -> 0
    if (initialIndex < 0 || initialIndex > 4) {
      initialIndex = 0; // Weekend -> Mon
    }

    _tabController =
        TabController(length: 5, vsync: this, initialIndex: initialIndex);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<String> _dayNames(AppLocalizations l10n) =>
      [l10n.dayMon, l10n.dayTue, l10n.dayWed, l10n.dayThu, l10n.dayFri];

  @override
  Widget build(BuildContext context) {
    final scheduleAsync = ref.watch(scheduleProvider);
    final l10n = AppLocalizations.of(context)!;

    return ModuleGuard(
      moduleKey: 'schedule',
      child: Scaffold(
      appBar: AppBar(
        title: Text(l10n.scheduleTitle),
        bottom: TabBar(
          controller: _tabController,
          tabs: _dayNames(l10n)
              .map((day) => Semantics(
                    label: '$day sekmesi',
                    button: true,
                    child: Tab(text: day),
                  ))
              .toList(),
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
        ),
      ),
      body: scheduleAsync.when(
        loading: () => Center(
          child: Semantics(
            liveRegion: true,
            label: 'Ders programı yükleniyor',
            child: const CircularProgressIndicator(),
          ),
        ),
        error: (err, stack) =>
            Center(child: Text(l10n.errorWithDetail(err.toString()))),
        data: (schedule) {
          return TabBarView(
            controller: _tabController,
            children: _days.map((dayKey) {
              final lessons = schedule[dayKey] ?? [];
              // Check if this is today's tab
              final now = DateTime.now();
              final todayIndex = now.weekday - 1;
              final isToday = (todayIndex >= 0 && todayIndex <= 4) &&
                  (int.tryParse(dayKey) == now.weekday);

              final dayIndex = _days.indexOf(dayKey);
              final dayLabel = _dayNames(l10n)[dayIndex];

              return ScheduleDayList(
                lessons: lessons,
                isToday: isToday,
                dayLabel: dayLabel,
              );
            }).toList(),
          );
        },
      ),
    ));
  }
}

class ScheduleDayList extends StatelessWidget {
  final List<ScheduleLesson> lessons;
  final bool isToday;
  final String dayLabel;

  const ScheduleDayList({
    super.key,
    required this.lessons,
    this.isToday = false,
    required this.dayLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    if (lessons.isEmpty) {
      return _buildEmptyState(theme, l10n);
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: lessons.length,
      itemBuilder: (context, index) {
        final lesson = lessons[index];
        return _LessonCard(
          lesson: lesson,
          isToday: isToday,
          dayLabel: dayLabel,
        );
      },
    );
  }

  Widget _buildEmptyState(ThemeData theme, AppLocalizations l10n) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ExcludeSemantics(
            child: Icon(Icons.weekend,
                size: 64,
                color: theme.appColors.textDisabled.withValues(alpha: 0.3)),
          ),
          const SizedBox(height: 16),
          Text(
            l10n.noClassToday,
            style:
                TextStyle(color: theme.appColors.textSecondary, fontSize: 16),
          ),
        ],
      ),
    );
  }
}

class _LessonCard extends StatelessWidget {
  final ScheduleLesson lesson;
  final bool isToday;
  final String dayLabel;

  const _LessonCard({
    required this.lesson,
    this.isToday = false,
    required this.dayLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final isPractice = lesson.isPractice;
    final isCurrent = isToday && lesson.isCurrent;
    final isPast = isToday && lesson.isPast;

    // Apply alpha to colors directly instead of using Opacity widget
    // (Opacity triggers expensive GPU saveLayer per frame)
    final accentColor = isPast
        ? (isPractice ? theme.appColors.success : theme.colorScheme.primary)
            .withValues(alpha: 0.5)
        : (isPractice ? theme.appColors.success : theme.colorScheme.primary);
    final cardColor = isPast
        ? (theme.cardTheme.color ?? theme.colorScheme.surface)
            .withValues(alpha: 0.5)
        : (theme.cardTheme.color ?? theme.colorScheme.surface);
    final primaryTextColor = isPast
        ? theme.colorScheme.onSurface.withValues(alpha: 0.5)
        : theme.colorScheme.onSurface;
    final secondaryTextColor = isPast
        ? theme.appColors.textSecondary.withValues(alpha: 0.5)
        : theme.appColors.textSecondary;
    final disabledTextColor = isPast
        ? theme.appColors.textDisabled.withValues(alpha: 0.5)
        : theme.appColors.textDisabled;

    final semanticLabel =
        '$dayLabel, ${lesson.time}, ${lesson.name}, ${lesson.location}, ${lesson.lecturer}'
        '${isCurrent ? ', ${l10n.nowBadge}' : ''}';

    return MergeSemantics(
      child: Semantics(
        container: true,
        label: semanticLabel,
        child: ExcludeSemantics(
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                if (!isPast)
                  BoxShadow(
                    color: theme.shadowColor.withValues(alpha: 0.05),
                    blurRadius: isCurrent ? 12 : 8,
                    offset: const Offset(0, 2),
                  ),
              ],
              border: isCurrent
                  ? Border.all(
                      color:
                          theme.colorScheme.tertiary, // clr_accent (orange/warning)
                      width: 2,
                    )
                  : Border(
                      left: BorderSide(color: accentColor, width: 4),
                    ),
            ),
            child: Stack(
              children: [
                Row(
                  children: [
                    // Time
                    ConstrainedBox(
                      constraints: const BoxConstraints(minWidth: 55),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          lesson.time.split('-')[0],
                          maxLines: 1,
                          softWrap: false,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: primaryTextColor,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            lesson.name,
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color: primaryTextColor),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(Icons.location_on,
                                  size: 14,
                                  color: isPast
                                      ? theme.colorScheme.secondary
                                          .withValues(alpha: 0.5)
                                      : theme.colorScheme.secondary),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  lesson.location,
                                  style: TextStyle(
                                      fontSize: 13, color: secondaryTextColor),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            lesson.lecturer,
                            style: TextStyle(
                                fontSize: 11,
                                color: disabledTextColor,
                                fontStyle: FontStyle.italic),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                // "NOW" Badge for current lesson
                if (isCurrent)
                  Positioned(
                    top: -4,
                    right: -4,
                    child: Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.tertiary, // clr_accent
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        l10n.nowBadge,
                        style: TextStyle(
                          color: theme.colorScheme.onTertiary,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
