import 'package:flutter/material.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../core/theme/theme_generator.dart';
import '../../../food/domain/food_menu.dart';
import '../../../grades/presentation/grades_screen.dart';
import '../../../calendar/presentation/calendar_screen.dart';
import '../../../transcript/presentation/transcript_screen.dart';
import '../../../schedule/presentation/schedule_screen.dart';
import '../../../user_manual/presentation/user_manual_screen.dart';
import '../../../personal_info/presentation/personal_info_screen.dart';
import '../../../student_file/presentation/student_file_screen.dart';
import '../../../advisor_info/presentation/advisor_info_screen.dart';
import '../../../gpa_history/presentation/gpa_history_screen.dart';
import '../../../enrolled_courses/presentation/enrolled_courses_screen.dart';
import '../../../offered_courses/presentation/offered_courses_screen.dart';
import '../../../department_schedule/presentation/department_schedule_screen.dart';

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

// --- Food Menu Mini Widget (Shows all 4 meals) ---
class FoodMenuWidget extends StatelessWidget {
  final FoodMenu? menu;
  const FoodMenuWidget({super.key, this.menu});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = theme.appColors;
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return DashboardCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.restaurant_menu, size: 20, color: colorScheme.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.foodMenuTitle,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: appColors.textSecondary,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (menu != null) ...[
            _mealRow(context, menu!.soup),
            _mealRow(context, menu!.mainDish),
            _mealRow(context, menu!.sideDish),
            _mealRow(context, menu!.dessert),
            const Spacer(),
            if (menu!.calorie > 0)
              Align(
                alignment: Alignment.bottomRight,
                child: Text(
                  "${menu!.calorie} kCal",
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: appColors.textSecondary),
                ),
              ),
          ] else ...[
            const Spacer(),
            Center(
              child: Column(
                children: [
                  Icon(Icons.coffee, size: 32, color: appColors.textSecondary),
                  const SizedBox(height: 8),
                  Text(
                    l10n.noFoodService,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: appColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const Spacer(),
          ],
        ],
      ),
    );
  }

  Widget _mealRow(BuildContext context, String meal) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("–  ",
              style: TextStyle(
                  color: colorScheme.secondary,
                  fontWeight: FontWeight.bold,
                  fontSize: 13)),
          Expanded(
            child: Text(
              _toTitleCase(meal),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface,
                fontSize: 13,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  String _toTitleCase(String text) {
    if (text.isEmpty || text == '-') return text;
    return text.split(' ').map((word) {
      if (word.isEmpty) return word;
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    }).join(' ');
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
    final l10n = AppLocalizations.of(context)!;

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
                l10n.academicCalendarWidget,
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
                  text: "${l10n.toFinalsLabel}\n",
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(color: colorScheme.onSurface),
                ),
                TextSpan(
                  text: l10n.daysRemaining("XX"), // Mock Data
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: accentColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextSpan(
                  text: "\n${l10n.remainingLabel}",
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

// --- Grades Card Widget (Shows AGNO / GPA) ---
class GradeGlanceWidget extends StatelessWidget {
  final String? gpa;
  const GradeGlanceWidget({super.key, this.gpa});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = theme.appColors;
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return DashboardCard(
      onTap: () => Navigator.push(
          context, MaterialPageRoute(builder: (_) => const GradesScreen())),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(Icons.school_outlined, size: 20, color: colorScheme.primary),
              const SizedBox(width: 8),
              Text(
                l10n.gradesWidgetTitle,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: appColors.textSecondary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          if (gpa != null && gpa!.isNotEmpty) ...[
            Row(
              children: [
                Icon(Icons.star_rounded, size: 18, color: appColors.special),
                const SizedBox(width: 4),
                Text(
                  l10n.agnoLabel,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: appColors.textSecondary,
                  ),
                ),
              ],
            ),
            Text(
              gpa!,
              style: theme.textTheme.headlineMedium?.copyWith(
                color: appColors.special,
                fontWeight: FontWeight.bold,
              ),
            ),
          ] else ...[
            Text(
              l10n.noAgnoInfo,
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: appColors.textSecondary),
            ),
          ],
          // CTA
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: colorScheme.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.allGradesCta,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 2),
                Icon(Icons.chevron_right, size: 14, color: colorScheme.primary),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// --- Favorites Widget ---
class FavoritesWidget extends StatelessWidget {
  const FavoritesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = theme.appColors;
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return DashboardCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.star_rounded, size: 20, color: appColors.special),
              const SizedBox(width: 8),
              Text(
                l10n.favoritesTitle,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: appColors.textSecondary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _ModuleBtn(
                icon: Icons.calendar_today_outlined,
                label: l10n.scheduleTitle,
                color: colorScheme.primary,
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const ScheduleScreen())),
              ),
              const SizedBox(width: 12),
              _ModuleBtn(
                icon: Icons.description_outlined,
                label: l10n.transcriptLabel,
                color: colorScheme.secondary,
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const TranscriptScreen())),
              ),
              const SizedBox(width: 12),
              _ModuleBtn(
                icon: Icons.event_note_outlined,
                label: l10n.examCalendarLabel,
                color: colorScheme.tertiary,
                onTap: () => _showComingSoon(context, l10n),
              ),
              const Spacer(),
            ],
          ),
        ],
      ),
    );
  }

  void _showComingSoon(BuildContext context, AppLocalizations l10n) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.comingSoonMessage),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}

// --- Other Modules Widget ---
class OtherModulesWidget extends StatelessWidget {
  const OtherModulesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = theme.appColors;
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return DashboardCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.apps_rounded, size: 20, color: colorScheme.primary),
              const SizedBox(width: 8),
              Text(
                l10n.otherModulesTitle,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: appColors.textSecondary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 8,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 12,
              crossAxisSpacing: 10,
              childAspectRatio: 0.8,
            ),
            itemBuilder: (context, index) {
              final items = <_ModuleItem>[
                _ModuleItem(
                  icon: Icons.dataset_linked_outlined,
                  label: 'Açılan Dersler',
                  color: colorScheme.secondary,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const OfferedCoursesScreen(),
                    ),
                  ),
                ),
                _ModuleItem(
                  icon: Icons.playlist_add_check_rounded,
                  label: l10n.enrolledCoursesLabel,
                  color: colorScheme.primary,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const EnrolledCoursesScreen(),
                    ),
                  ),
                ),
                _ModuleItem(
                  icon: Icons.table_chart_outlined,
                  label: l10n.departmentScheduleLabel,
                  color: appColors.special,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const DepartmentScheduleScreen(),
                    ),
                  ),
                ),
                _ModuleItem(
                  icon: Icons.bar_chart_rounded,
                  label: l10n.termAverageLabel,
                  color: colorScheme.tertiary,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const GpaHistoryScreen(),
                    ),
                  ),
                ),
                _ModuleItem(
                  icon: Icons.menu_book_outlined,
                  label: l10n.userManualTitle,
                  color: colorScheme.primary,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const UserManualScreen(),
                    ),
                  ),
                ),
                _ModuleItem(
                  icon: Icons.badge_outlined,
                  label: 'Danışman',
                  color: colorScheme.tertiary,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AdvisorInfoScreen(),
                    ),
                  ),
                ),
                _ModuleItem(
                  icon: Icons.person_outline,
                  label: l10n.personalInfoTitle,
                  color: colorScheme.secondary,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PersonalInfoScreen(),
                    ),
                  ),
                ),
                _ModuleItem(
                  icon: Icons.folder_shared_outlined,
                  label: l10n.studentFileTitle,
                  color: appColors.special,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const StudentFileScreen(),
                    ),
                  ),
                ),
              ];
              final item = items[index];
              return _ModuleBtn(
                icon: item.icon,
                label: item.label,
                color: item.color,
                onTap: item.onTap,
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ModuleBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ModuleBtn({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, size: 24, color: color),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 32,
            child: Text(
              label,
              style: theme.textTheme.labelSmall?.copyWith(
                fontSize: 11,
                color: color,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _ModuleItem {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ModuleItem({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });
}
