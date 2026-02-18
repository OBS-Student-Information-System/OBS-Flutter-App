import 'package:flutter/material.dart';
import '../../../../core/theme/theme_generator.dart';
import '../../../grades/domain/entities/grade_entity.dart';
import '../../../food/domain/food_menu.dart';
import '../../../schedule/domain/schedule_model.dart';
import '../../../grades/presentation/grades_screen.dart';
import '../../../calendar/presentation/calendar_screen.dart';
import '../../../transcript/presentation/transcript_screen.dart';
import '../../../schedule/presentation/schedule_screen.dart';

// --- Base Card ---
class DashboardCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final Color? color;
  final Color? borderColor;

  const DashboardCard({
    super.key,
    required this.child,
    this.onTap,
    this.color,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color ?? theme.cardColor,
          borderRadius: BorderRadius.circular(20),
          border: borderColor != null
              ? Border.all(color: borderColor!, width: 2)
              : null,
          boxShadow: [
            BoxShadow(
              color: theme.shadowColor.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(16),
        child: child,
      ),
    );
  }
}

// --- Dining Mini Widget ---
class DiningMiniWidget extends StatelessWidget {
  final FoodMenu? menu;
  const DiningMiniWidget({super.key, this.menu});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = theme.appColors;
    final colorScheme = theme.colorScheme;

    return DashboardCard(
      onTap: () {
        if (menu == null) return;
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text("Günün Menüsü (${menu!.date})"),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildMenuItem(context, "Ana Yemek", menu!.mainDish),
                _buildMenuItem(context, "Yan Yemek", menu!.sideDish),
                _buildMenuItem(context, "Çorba", menu!.soup),
                _buildMenuItem(context, "Tatlı/Diğer", menu!.dessert),
                const Divider(),
                Text(
                  "Toplam Kalori: ${menu!.calorie} kCal",
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: appColors.textSecondary),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Kapat"),
              ),
            ],
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.restaurant_menu,
                  size: 20, color: colorScheme.secondary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  "Yemekhane",
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: appColors.textSecondary,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          // Removed Spacer
          Text(
            menu?.mainDish ?? "Menü Bilgisi Yok",
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: colorScheme.onSurface,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            "${menu?.calorie ?? 0} kCal",
            style: theme.textTheme.bodySmall
                ?.copyWith(color: appColors.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
                color: Theme.of(context).primaryColor,
              ),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}

// --- Next Lesson Widget (Replaces Grade Glance) ---
class NextLessonWidget extends StatelessWidget {
  final ScheduleLesson? lesson;
  const NextLessonWidget({super.key, this.lesson});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = theme.appColors;
    final colorScheme = theme.colorScheme;

    if (lesson == null) {
      // Empty state
      return DashboardCard(
        onTap: () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => const ScheduleScreen())),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.event_available,
                color: appColors.textSecondary, size: 32),
            const SizedBox(height: 8),
            Text(
              "Başka Ders Yok",
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: appColors.neutral,
              ),
            ),
            Text(
              "Programı Gör",
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: appColors.textSecondary),
            ),
          ],
        ),
      );
    }

    return DashboardCard(
      onTap: () {
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => const ScheduleScreen()));
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(Icons.class_outlined, size: 20, color: colorScheme.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  "Sonraki Ders",
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: appColors.textSecondary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          // Removed Spacer
          Text(
            lesson!.name,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: colorScheme.onSurface,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.access_time, size: 12, color: appColors.textSecondary),
              const SizedBox(width: 4),
              Text(
                lesson!.time,
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: appColors.textSecondary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// --- Countdown Widget ---
class CountdownWidget extends StatelessWidget {
  const CountdownWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = theme.appColors;
    final colorScheme = theme.colorScheme;

    // Configured tertiary as accent in ThemeGenerator
    final accentColor = colorScheme.tertiary;

    return DashboardCard(
      onTap: () {
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => const CalendarScreen()));
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.timer_outlined, size: 20, color: accentColor),
              const SizedBox(width: 8),
              Text(
                "Akademik Takvim",
                style: theme.textTheme.labelMedium?.copyWith(
                  color: appColors.textSecondary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const Spacer(),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: "Finallere\n",
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(color: colorScheme.onSurface),
                ),
                TextSpan(
                  text: "XX Gün", // Mock Data
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: accentColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextSpan(
                  text: "\nkaldı",
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(color: colorScheme.onSurface),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// --- Quick Menu Widget ---
class QuickMenuWidget extends StatelessWidget {
  const QuickMenuWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = theme.appColors;
    final colorScheme = theme.colorScheme;

    return DashboardCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Hızlı Erişim",
            style: theme.textTheme.labelMedium?.copyWith(
              color: appColors.textSecondary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _QuickBtn(
                  icon: Icons.description_outlined,
                  label: "Transkript",
                  color: colorScheme.secondary,
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const TranscriptScreen())),
                ),
                _QuickBtn(
                  icon: Icons.schedule,
                  label: "Ders Prog.",
                  color: colorScheme.primary,
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const ScheduleScreen())),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickBtn({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 24, color: color),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: color,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// --- Grade Glance Widget (Restored/Renamed for swapped view) ---
class GradeGlanceWidget extends StatelessWidget {
  final GradeEntity? grade;
  const GradeGlanceWidget({super.key, this.grade});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = theme.appColors;

    return DashboardCard(
      onTap: () => Navigator.push(
          context, MaterialPageRoute(builder: (_) => const GradesScreen())),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(Icons.school_outlined, size: 20, color: appColors.success),
              const SizedBox(width: 8),
              Text(
                "Son Not",
                style: theme.textTheme.labelMedium?.copyWith(
                  color: appColors.textSecondary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          // Removed Spacer
          if (grade != null) ...[
            Text(
              grade!.courseName,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              grade!.letterGrade ?? '-',
              style: theme.textTheme.headlineSmall?.copyWith(
                color: appColors.success,
                fontWeight: FontWeight.bold,
                // backgroundColor: appColors.success.withAlpha(30), // Optional highlight
              ),
            ),
          ] else ...[
            Text(
              "Not Bulunamadı",
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: appColors.textSecondary),
            ),
            const Text("-"),
          ]
        ],
      ),
    );
  }
}
