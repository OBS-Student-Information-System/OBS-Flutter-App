import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../core/theme/theme_generator.dart';
import '../../application/favorite_modules_provider.dart';
import '../../../food/domain/food_menu.dart';
import '../../../grades/presentation/grades_screen.dart';
import '../../../calendar/presentation/calendar_screen.dart';
import 'favorites/favorite_grid_widget.dart';
import 'favorites/favorite_module_definition.dart';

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

    final foodSemanticLabel = menu != null
        ? '${l10n.foodMenuTitle}. ${_toTitleCase(menu!.soup)}, ${_toTitleCase(menu!.mainDish)}, ${_toTitleCase(menu!.sideDish)}, ${_toTitleCase(menu!.dessert)}. ${menu!.calorie} kCal.'
        : '${l10n.foodMenuTitle}. ${l10n.noFoodService}.';

    return MergeSemantics(
      child: Semantics(
        container: true,
        label: foodSemanticLabel,
        child: ExcludeSemantics(
          child: DashboardCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    ExcludeSemantics(
                      child: Icon(Icons.restaurant_menu,
                          size: 20, color: colorScheme.primary),
                    ),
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
                  const SizedBox(height: 12),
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
                  Center(
                    child: Column(
                      children: [
                        ExcludeSemantics(
                          child: Icon(Icons.coffee,
                              size: 32, color: appColors.textSecondary),
                        ),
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
                ],
              ],
            ),
          ),
        ),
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

    return MergeSemantics(
      child: Semantics(
        container: true,
        button: true,
        onTapHint: 'Detayları görmek için çift dokunun',
        label:
            '${l10n.academicCalendarWidget}. ${l10n.toFinalsLabel}. ${l10n.daysRemaining("XX")}. ${l10n.remainingLabel}.',
        child: ExcludeSemantics(
          child: DashboardCard(
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const CalendarScreen()));
            },
            child: SingleChildScrollView(
              physics: const NeverScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      ExcludeSemantics(
                        child: Icon(Icons.timer_outlined,
                            size: 20, color: accentColor),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          l10n.academicCalendarWidget,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: appColors.textSecondary,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: RichText(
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
                  ),
                ],
              ),
            ),
          ),
        ),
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

    final gpaSemanticLabel = (gpa != null && gpa!.isNotEmpty)
        ? 'Genel Not Ortalaması, ${_spokenGpa(gpa!)}'
        : 'Genel Not Ortalaması, ${l10n.noAgnoInfo}';

    return MergeSemantics(
      child: Semantics(
        container: true,
        button: true,
        onTapHint: 'Detayları görmek için çift dokunun',
        label: '${l10n.gradesWidgetTitle}. $gpaSemanticLabel.',
        child: ExcludeSemantics(
          child: DashboardCard(
            onTap: () => Navigator.push(
                context, MaterialPageRoute(builder: (_) => const GradesScreen())),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1) Header
                Row(
                  children: [
                    ExcludeSemantics(
                      child: Icon(Icons.school_outlined,
                          size: 20, color: colorScheme.primary),
                    ),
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

                // 2) Middle content (bulletproof)
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        (gpa != null && gpa!.isNotEmpty) ? gpa! : l10n.noAgnoInfo,
                        style: (gpa != null && gpa!.isNotEmpty)
                            ? theme.textTheme.displayMedium?.copyWith(
                                color: appColors.special,
                                fontWeight: FontWeight.bold,
                                height: 1.0,
                              )
                            : theme.textTheme.bodyMedium?.copyWith(
                                color: appColors.textSecondary,
                                height: 1.0,
                              ),
                        textScaler: MediaQuery.textScalerOf(context).clamp(
                          minScaleFactor: 1.0,
                          maxScaleFactor: 1.1,
                        ),
                        maxLines: 1,
                      ),
                    ),
                  ),
                ),

                // 3) CTA
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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
                        ExcludeSemantics(
                          child: Icon(Icons.chevron_right,
                              size: 14, color: colorScheme.primary),
                        ),
                      ],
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

  String _spokenGpa(String value) {
    return value.replaceAll('.', ' virgül ');
  }
}

// --- Favorites Widget ---
class FavoritesWidget extends StatelessWidget {
  const FavoritesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = theme.appColors;
    final l10n = AppLocalizations.of(context)!;

    return MergeSemantics(
      child: Semantics(
        container: true,
        label: '${l10n.favoritesTitle} bölümü.',
        child: DashboardCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ExcludeSemantics(
                    child: Icon(Icons.star_rounded,
                        size: 20, color: appColors.special),
                  ),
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
              const FavoriteGridWidget(),
            ],
          ),
        ),
      ),
    );
  }
}

// --- Other Modules Widget ---
class OtherModulesWidget extends ConsumerWidget {
  const OtherModulesWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final appColors = theme.appColors;
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final favorites = ref.watch(favoriteModulesProvider);
    final allModules = buildFavoriteModuleDefinitions(context);
    final displayModules =
        allModules.where((module) => !favorites.contains(module.id)).toList();

    if (displayModules.isEmpty) {
      return const SizedBox.shrink();
    }

    return MergeSemantics(
      child: Semantics(
        container: true,
        label: '${l10n.otherModulesTitle} bölümü.',
        child: DashboardCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ExcludeSemantics(
                    child: Icon(Icons.apps_rounded,
                        size: 20, color: colorScheme.primary),
                  ),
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
              Builder(builder: (context) {
                final textScale = MediaQuery.textScalerOf(context).scale(1.0);
                final dynamicExtent = 110.0 + ((textScale - 1.0) * 60.0);

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: displayModules.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    mainAxisExtent: dynamicExtent,
                  ),
                  itemBuilder: (context, index) {
                    final item = displayModules[index];
                    return _ModuleBtn(
                      icon: item.icon,
                      label: item.label,
                      color: item.color,
                      onTap: item.onTap,
                    );
                  },
                );
              }),
            ],
          ),
        ),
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
    return MergeSemantics(
      child: Semantics(
        button: true,
        label: label,
        onTapHint: 'Detayları görmek için çift dokunun',
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ExcludeSemantics(
                  child: Icon(icon, size: 24, color: color),
                ),
              ),
              const SizedBox(height: 8),
              Flexible(
                fit: FlexFit.loose,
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
        ),
      ),
    );
  }
}
