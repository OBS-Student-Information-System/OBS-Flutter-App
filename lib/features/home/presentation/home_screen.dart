import 'package:flutter/material.dart';
import '../../../l10n/generated/app_localizations.dart';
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
            const ContextualHero(),

            const SliverToBoxAdapter(
              child: SizedBox(height: 20),
            ),

            // 3. Bento Grid (Asymmetric Layout per doc spec)
            metricsAsync.when(
              data: (metrics) {
                return SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  sliver: SliverToBoxAdapter(
                    child: Builder(builder: (context) {
                      final textScale = MediaQuery.textScalerOf(context).scale(1.0);
                      final dynamicHeight =
                          280.0 + ((textScale - 1.0) * 120.0);

                      return SizedBox(
                        height: dynamicHeight,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Left Column: Food Menu (Tall)
                            Expanded(
                              child: FoodMenuWidget(menu: metrics.dailyMenu),
                            ),
                            const SizedBox(width: 16),
                            // Right Column: Notlar + Countdown (Stacked)
                            Expanded(
                              child: Column(
                                children: [
                                  Expanded(
                                    child: GradeGlanceWidget(gpa: metrics.gpa),
                                  ),
                                  const SizedBox(height: 16),
                                  const Expanded(
                                    child: CountdownWidget(),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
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
                child: Center(
                    child: Text(AppLocalizations.of(context)!
                        .errorWithDetail(err.toString()))),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: 16),
            ),

            // 4. Favorites & Other Modules
            const SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverToBoxAdapter(
                child: FavoritesWidget(),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: 16),
            ),

            const SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverToBoxAdapter(
                child: OtherModulesWidget(),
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
