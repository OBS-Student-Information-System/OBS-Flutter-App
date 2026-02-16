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
            const SliverToBoxAdapter(
              child: ContextualHero(),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: 20),
            ),

            // 3. Modular Grid
            // We use metrics data to populate widgets
            metricsAsync.when(
              data: (metrics) => SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverGrid.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.85, // Adjust for card height
                  children: [
                    // Widget 1: Dining (or others if not lunch time)
                    DiningMiniWidget(menu: metrics.dailyMenu),

                    // Widget 2: Next Lesson (Replaces Grades)
                    NextLessonWidget(lesson: metrics.nextLesson),

                    // Widget 3: Countdown
                    const CountdownWidget(),

                    // Widget 4: Quick Menu
                    const QuickMenuWidget(),
                  ],
                ),
              ),
              loading: () => const SliverToBoxAdapter(
                child: Center(child: CircularProgressIndicator()),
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
