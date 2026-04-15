import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../core/widgets/module_guard.dart';
import 'controller/grades_controller.dart';
import 'widgets/grade_card.dart';

class GradesScreen extends ConsumerWidget {
  const GradesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    // Watch controller state (handles both initial load and background refresh)
    final gradesState = ref.watch(gradesControllerProvider);

    // Watch available terms
    final termsAsync = ref.watch(availableTermsProvider);
    final selectedTerm = ref.watch(selectedTermProvider);

    // Listen for transient errors (e.g. background refresh failure)
    ref.listen(gradesControllerProvider, (previous, next) {
      if (next is AsyncError && previous is! AsyncError) {
        // Show snackbar only if we have data (transient error pattern)
        // If we don't have data, the UI will show the Error Widget anyway.
        // But for better UX, we can show it always or selectively.
        // Here: if we have valid value but got an error (background refresh), show snackbar.
        if (previous?.hasValue == true) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(next.error.toString()),
              backgroundColor: Colors.red,
              action: SnackBarAction(
                label: l10n.retryLabel,
                textColor: Colors.white,
                onPressed: () =>
                    ref.read(gradesControllerProvider.notifier).refreshGrades(),
              ),
            ),
          );
        }
      }
    });

    return ModuleGuard(
      moduleKey: 'grades',
      child: Scaffold(
        backgroundColor: colorScheme.surfaceContainerLow, // P2-3
        appBar: AppBar(
          title: Text(l10n.gradesTitle),
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          elevation: 0,
        ),
        body: Column(
          children: [
            // Semester Filter
            termsAsync.when(
              data: (terms) {
                if (terms.isEmpty) return const SizedBox.shrink();

                // TODO(P2): Anti-pattern — state mutation during build via Future.microtask.
                // Ideally, SelectedTerm.build() should resolve the default term itself
                // by watching availableTermsProvider, removing the need for this workaround.
                final currentTerm = selectedTerm ?? terms.first['term_id'];

                if (selectedTerm == null) {
                  Future.microtask(() {
                    ref
                        .read(selectedTermProvider.notifier)
                        .setTerm(terms.first['term_id']);
                  });
                }

                final selectedTermName = terms
                    .firstWhere(
                      (term) => term['term_id'] == currentTerm,
                      orElse: () => terms.first,
                    )['term_name']!;

                return MergeSemantics(
                  child: Semantics(
                    container: true,
                    label: '${l10n.termLabel} $selectedTermName',
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      color: colorScheme.surface,
                      child: Row(
                        children: [
                          Text(
                            l10n.termLabel,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Semantics(
                              button: true,
                              label: '${l10n.termLabel} $selectedTermName',
                              onTapHint: 'Dönem seçmek için çift dokunun',
                              child: Container(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                                decoration: BoxDecoration(
                                  color: colorScheme.surface,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color:
                                        colorScheme.primary.withValues(alpha: 0.2),
                                  ),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: currentTerm,
                                    isExpanded: true,
                                    dropdownColor: colorScheme.surface,
                                    icon: ExcludeSemantics(
                                      child: Icon(Icons.arrow_drop_down,
                                          color: colorScheme.primary),
                                    ),
                                    items: terms.map((term) {
                                      return DropdownMenuItem(
                                        value: term['term_id'],
                                        child: Text(
                                          term['term_name']!,
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: colorScheme.onSurface,
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                    onChanged: (value) {
                                      if (value != null) {
                                        ref
                                            .read(selectedTermProvider.notifier)
                                            .setTerm(value);
                                      }
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
              loading: () => Semantics(
                liveRegion: true,
                label: 'Dönemler yükleniyor',
                child: const LinearProgressIndicator(minHeight: 2),
              ),
              error: (_, __) => const SizedBox.shrink(),
            ),

            // Grades List
            Expanded(
              child: gradesState.when(
                // Data State (Success or Cached)
                data: (allGrades) {
                  if (allGrades.isEmpty) {
                    return _buildEmptyState(colorScheme, l10n);
                  }

                  return RefreshIndicator(
                    onRefresh: () => ref
                        .read(gradesControllerProvider.notifier)
                        .refreshGrades(),
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      itemCount: allGrades.length,
                      itemBuilder: (context, index) {
                        final grade = allGrades[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: GradeCard(
                            grade: grade,
                            onTap: () {
                              ref
                                  .read(gradesControllerProvider.notifier)
                                  .markGradeAsSeen(
                                      grade.courseCode, grade.termId);
                            },
                          ),
                        );
                      },
                    ),
                  );
                },

                // Loading State (Initial Fetch)
                loading: () => Center(
                  child: Semantics(
                    liveRegion: true,
                    label: 'Notlar yükleniyor',
                    child: const CircularProgressIndicator(),
                  ),
                ),

                // Error State
                error: (error, stack) => Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const ExcludeSemantics(
                        child: Icon(Icons.error_outline,
                            size: 48, color: Colors.red),
                      ),
                      const SizedBox(height: 16),
                      Text(l10n.errorWithDetail(error.toString())),
                      const SizedBox(height: 16),
                      Semantics(
                        button: true,
                        label: l10n.retryButton,
                        onTapHint: 'Notları tekrar yüklemek için çift dokunun',
                        child: ElevatedButton(
                          onPressed: () => ref
                              .read(gradesControllerProvider.notifier)
                              .refreshGrades(),
                          child: Text(l10n.retryButton),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(ColorScheme colorScheme, AppLocalizations l10n) {
    return Center(
      child: ListView(
        shrinkWrap: true,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.school_outlined,
                size: 64,
                color: colorScheme.primary.withValues(alpha: 0.5),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.noGradesFound,
                style: TextStyle(
                  fontSize: 16,
                  color: colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
