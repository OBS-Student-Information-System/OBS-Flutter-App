import 'package:flutter/material.dart';
import '../../../../core/theme/theme_generator.dart';
import '../../../food/domain/food_menu.dart';
import '../../../grades/presentation/grades_screen.dart';
import '../../../calendar/presentation/calendar_screen.dart';
import '../../../transcript/presentation/transcript_screen.dart';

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

// --- Dining Mini Widget (Shows all 4 meals) ---
class DiningMiniWidget extends StatelessWidget {
  final FoodMenu? menu;
  const DiningMiniWidget({super.key, this.menu});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = theme.appColors;
    final colorScheme = theme.colorScheme;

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
                  "Yemek Menüsü",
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
                    "Bugün yemek hizmeti yok",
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

// --- Grades Card Widget (Shows AGNO / GPA) ---
class GradeGlanceWidget extends StatelessWidget {
  final String? gpa;
  const GradeGlanceWidget({super.key, this.gpa});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = theme.appColors;
    final colorScheme = theme.colorScheme;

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
                "Notlar",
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
                  "AGNO",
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
              "AGNO Bilgisi Yok",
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
                  "Tüm Notlar",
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

// --- Other Modules Widget ---
class OtherModulesWidget extends StatelessWidget {
  const OtherModulesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = theme.appColors;
    final colorScheme = theme.colorScheme;

    return DashboardCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.apps_rounded, size: 20, color: colorScheme.primary),
              const SizedBox(width: 8),
              Text(
                "Diğer Modüller",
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
                icon: Icons.description_outlined,
                label: "Transkript",
                color: colorScheme.secondary,
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const TranscriptScreen())),
              ),
              const SizedBox(width: 12),
              _ModuleBtn(
                icon: Icons.event_note_outlined,
                label: "Sınav\nTakvimi",
                color: colorScheme.tertiary,
                onTap: () => _showComingSoon(context),
              ),
              const SizedBox(width: 12),
              _ModuleBtn(
                icon: Icons.table_chart_outlined,
                label: "Bölüm\nProgramı",
                color: colorScheme.primary,
                onTap: () => _showComingSoon(context),
              ),
              const SizedBox(width: 12),
              _ModuleBtn(
                icon: Icons.bar_chart_rounded,
                label: "Dönem\nOrtalama",
                color: appColors.special,
                onTap: () => _showComingSoon(context),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Bu özellik yakında eklenecek ✨"),
        duration: Duration(seconds: 2),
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
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, size: 22, color: color),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: color,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
}
