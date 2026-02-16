import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/schedule_repository.dart';
import '../../../../core/theme/theme_generator.dart';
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
  final List<String> _dayNames = ['PZT', 'SAL', 'ÇAR', 'PER', 'CUM'];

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

  @override
  Widget build(BuildContext context) {
    final scheduleAsync = ref.watch(scheduleProvider);
    final theme = Theme.of(context);
    // final isDark = theme.brightness == Brightness.dark; // Unused for now

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ders Programı'),
        bottom: TabBar(
          controller: _tabController,
          tabs: _dayNames.map((day) => Tab(text: day)).toList(),
          indicatorColor: theme.colorScheme.primary,
          labelColor: theme.colorScheme.primary,
          unselectedLabelColor: theme.appColors.textDisabled,
        ),
      ),
      body: scheduleAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Hata: $err')),
        data: (schedule) {
          return TabBarView(
            controller: _tabController,
            children: _days.map((dayKey) {
              final lessons = schedule[dayKey] ?? [];
              if (lessons.isEmpty) {
                return _buildEmptyState(theme);
              }
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: lessons.length,
                itemBuilder: (context, index) {
                  // Check if this is today's tab
                  final now = DateTime.now();
                  final todayIndex = now.weekday - 1;
                  final isToday = (todayIndex >= 0 && todayIndex <= 4) &&
                      (int.tryParse(dayKey) == now.weekday);

                  return _LessonCard(
                    lesson: lessons[index],
                    isToday: isToday,
                  );
                },
              );
            }).toList(),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.weekend,
              size: 64,
              color: theme.appColors.textDisabled.withValues(alpha: 0.3)),
          const SizedBox(height: 16),
          Text(
            "Bugün ders yok, keyfine bak!",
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

  const _LessonCard({
    required this.lesson,
    this.isToday = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isPractice = lesson.isPractice;
    final isCurrent = isToday && lesson.isCurrent;
    final isPast = isToday && lesson.isPast;

    final accentColor =
        isPractice ? theme.appColors.success : theme.colorScheme.primary;
    final opacity = isPast ? 0.5 : 1.0;

    return Opacity(
      opacity: opacity,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: theme.cardTheme.color ?? theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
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
                SizedBox(
                  width: 50,
                  child: Text(
                    lesson.time.split('-')[0],
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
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
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 15),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.location_on,
                              size: 14, color: theme.colorScheme.secondary),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              lesson.location,
                              style: TextStyle(
                                  fontSize: 13,
                                  color: theme.appColors.textSecondary),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        lesson.lecturer,
                        style: TextStyle(
                            fontSize: 11,
                            color: theme.appColors.textDisabled,
                            fontStyle: FontStyle.italic),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            // "ŞİMDİ" Badge for current lesson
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
                    'ŞİMDİ',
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
    );
  }
}
