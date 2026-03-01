import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../core/theme/theme_generator.dart';
import '../../../../core/widgets/module_guard.dart';
import '../data/calendar_repository.dart';
import '../domain/entities/calendar_entity.dart';

class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _initialScrollDone = false;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToActiveEvent(List<CalendarEntity> entries) {
    if (_initialScrollDone) return;

    // Find first active or future event
    final index = entries.indexWhere((e) =>
        e.status == EventStatus.active || e.status == EventStatus.future);

    if (index != -1) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          // Scroll a bit before the event to give context
          _scrollController.jumpTo(
            index *
                80.0, // Approximate height, or use proper itemScrollController for precision
          );
        }
      });
    }
    _initialScrollDone = true;
  }

  @override
  Widget build(BuildContext context) {
    final calendarAsync = ref.watch(academicCalendarProvider);
    final l10n = AppLocalizations.of(context)!;

    return ModuleGuard(
      moduleKey: 'calendar',
      child: Scaffold(
      appBar: AppBar(
        title: Text(l10n.academicCalendarTitle),
      ),
      body: calendarAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) =>
            Center(child: Text(l10n.calendarError(err.toString()))),
        data: (entries) {
          if (entries.isEmpty) {
            return Center(child: Text(l10n.calendarEmpty));
          }

          // Trigger scroll once
          _scrollToActiveEvent(entries);

          return ListView.builder(
            controller: _scrollController,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            itemCount: entries.length,
            itemBuilder: (context, index) {
              final entry = entries[index];
              return _TimelineItem(
                entry: entry,
                isLast: index == entries.length - 1,
              );
            },
          );
        },
      ),
    ));
  }
}

class _TimelineItem extends StatelessWidget {
  final CalendarEntity entry;
  final bool isLast;

  const _TimelineItem({
    required this.entry,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final status = entry.status;
    final l10n = AppLocalizations.of(context)!;

    // Define styles based on status
    final Color textColor;
    final Color dotColor;
    final Color lineColor;
    final FontWeight fontWeight;
    final BoxDecoration? cardDecoration;

    switch (status) {
      case EventStatus.past:
        textColor = theme.appColors.textDisabled;
        dotColor = Colors.transparent; // Ghost ring
        lineColor = isDark ? const Color(0xFF374151) : const Color(0xFFE5E7EB);
        fontWeight = FontWeight.normal;
        cardDecoration = null;
        break;
      case EventStatus.active:
        textColor = theme.colorScheme.primary;
        dotColor = theme.appColors.warning;
        lineColor = theme.colorScheme.primary;
        fontWeight = FontWeight.bold;
        cardDecoration = BoxDecoration(
          color: theme.colorScheme.primary.withValues(alpha: 0.1),
          border: Border(
            left: BorderSide(color: theme.appColors.warning, width: 4),
          ),
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(8),
            bottomRight: Radius.circular(8),
          ),
        );
        break;
      case EventStatus.future:
        textColor =
            theme.textTheme.bodyMedium?.color ?? theme.colorScheme.onSurface;
        dotColor = theme.colorScheme.secondary;
        lineColor = isDark ? const Color(0xFF374151) : const Color(0xFFE5E7EB);
        fontWeight = FontWeight.normal;
        cardDecoration = null;
        break;
    }

    // Simplified structure to avoid IntrinsicHeight issues
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Timeline Column (40px)
        SizedBox(
          width: 40,
          child: Column(
            children: [
              Text(
                _formatDateShort(entry.startDateTime, l10n),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: status == EventStatus.past
                      ? (isDark ? Colors.grey.shade700 : Colors.grey.shade400)
                      : (isDark ? Colors.grey.shade400 : Colors.black54),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              SizedBox(
                height: 40,
                child: Center(
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: dotColor == Colors.transparent
                          ? theme.scaffoldBackgroundColor
                          : dotColor,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: status == EventStatus.past
                            ? (isDark
                                ? Colors.grey.shade800
                                : Colors.grey.shade300)
                            : (dotColor == Colors.transparent
                                ? lineColor
                                : dotColor),
                        width: 2,
                      ),
                    ),
                  ),
                ),
              ),
              // Line connection to next item if needed (visual enhancement)
              if (!isLast)
                Container(
                  width: 2,
                  height: 40, // Fixed height connector for visual continuity
                  color: lineColor,
                ),
            ],
          ),
        ),

        const SizedBox(width: 8),

        // 2. Content Column
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(12),
            decoration: cardDecoration,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        entry.name,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: fontWeight,
                          color: textColor,
                        ),
                      ),
                    ),
                    if (status == EventStatus.active)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          l10n.calendarNowTag,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${entry.startDate} - ${entry.endDate}',
                  style: TextStyle(
                    fontSize: 12,
                    color: status == EventStatus.past
                        ? (isDark ? Colors.grey.shade700 : Colors.grey.shade300)
                        : (isDark
                            ? Colors.grey.shade400
                            : Colors.grey.shade600),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _formatDateShort(DateTime? date, AppLocalizations l10n) {
    if (date == null) return '';
    final months = [
      '',
      l10n.monthJan,
      l10n.monthFeb,
      l10n.monthMar,
      l10n.monthApr,
      l10n.monthMay,
      l10n.monthJun,
      l10n.monthJul,
      l10n.monthAug,
      l10n.monthSep,
      l10n.monthOct,
      l10n.monthNov,
      l10n.monthDec
    ];
    return '${date.day}\n${months[date.month]}';
  }
}
