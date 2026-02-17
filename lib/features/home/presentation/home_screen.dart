import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../application/dashboard_provider.dart';
import 'widgets/profile_header.dart';
import 'widgets/contextual_hero.dart';
import 'widgets/dashboard_widgets.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    print("### HOMESCREEN: Building...");
    final metricsAsync = ref.watch(dashboardMetricsProvider);

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // 1. Profile Header
            const SliverToBoxAdapter(
              child: ProfileHeader(),
            ),

            // 2. Contextual Hero
            const ContextualHero(),

            const SliverToBoxAdapter(
              child: SizedBox(height: 20),
            ),

            // 3. Modular Grid (Smart Logic)
            metricsAsync.when(
              data: (metrics) {
                // Determine what is shown in Hero to avoid duplication
                bool isFoodInHero = metrics.context == DashboardContext.food &&
                    metrics.dailyMenu != null;
                // Hero shows lesson if context is lesson OR if free (fallback to next lesson)
                bool isLessonInHero =
                    !isFoodInHero && metrics.nextLesson != null;

                Widget slot1Widget;
                Widget slot2Widget;

                if (isFoodInHero) {
                  // Hero: Food -> Grid: Next Lesson + Grades
                  slot1Widget = NextLessonWidget(lesson: metrics.nextLesson);
                  slot2Widget = GradeGlanceWidget(grade: metrics.latestGrade);
                } else if (isLessonInHero) {
                  // Hero: Lesson -> Grid: Dining + Grades
                  slot1Widget = DiningMiniWidget(menu: metrics.dailyMenu);
                  slot2Widget = GradeGlanceWidget(grade: metrics.latestGrade);
                } else {
                  // Hero: Free (No upcoming lesson) -> Grid: Dining + Grades
                  slot1Widget = DiningMiniWidget(menu: metrics.dailyMenu);
                  slot2Widget = GradeGlanceWidget(grade: metrics.latestGrade);
                }

                return SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  sliver: SliverGrid.count(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.85,
                    children: [
                      slot1Widget,
                      slot2Widget,
                      const CountdownWidget(),
                      const QuickMenuWidget(),
                    ],
                  ),
                );
              },
              loading: () => const SliverToBoxAdapter(
                child: SizedBox(
                  height: 300,
                  child: Center(child: CircularProgressIndicator()),
                ),
              ),
              error: (err, stack) => SliverToBoxAdapter(
                child: Center(child: Text("Hata: $err")),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: 40), // Bottom padding
            ),
          ],
        ),
      ),
    );
  }
}
