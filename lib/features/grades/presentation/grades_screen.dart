import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../data/grades_repository.dart';
import 'widgets/grade_card.dart';

class GradesScreen extends ConsumerStatefulWidget {
  const GradesScreen({super.key});

  @override
  ConsumerState<GradesScreen> createState() => _GradesScreenState();
}

class _GradesScreenState extends ConsumerState<GradesScreen> {
  String? _selectedTermId;
  List<Map<String, String>> _availableTerms = [];

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    debugPrint('[GRADES_SCREEN] Loading initial data...');
    final repo = await ref.read(gradesRepositoryProvider.future);

    // Fetch available semesters from backend
    debugPrint('[GRADES_SCREEN] Fetching available terms...');
    final terms = await repo.fetchAvailableTerms();
    debugPrint('[GRADES_SCREEN] Fetched ${terms.length} terms: $terms');

    setState(() {
      _availableTerms = terms;
      // Set default to most recent if not selected
      if (terms.isNotEmpty && _selectedTermId == null) {
        _selectedTermId = terms.first['term_id'];
        debugPrint('[GRADES_SCREEN] Selected default term: $_selectedTermId');
      }
    });

    // Fetch grades for selected term
    debugPrint('[GRADES_SCREEN] Fetching grades for term: $_selectedTermId');
    await _loadGrades();
  }

  Future<void> _loadGrades() async {
    final repo = await ref.read(gradesRepositoryProvider.future);
    await repo.fetchGrades(termId: _selectedTermId);
    // Trigger UI rebuild after cache is updated
    if (mounted) setState(() {});
  }

  Future<void> _refreshGrades() async {
    await _loadGrades();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6), // clr_background
      appBar: AppBar(
        title: Text(l10n.gradesTitle),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        elevation: 0,
      ),
      body: RefreshIndicator(
        onRefresh: _refreshGrades,
        child: FutureBuilder(
          future: ref.watch(gradesRepositoryProvider.future),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(
                child: Text('Hata: ${snapshot.error}'),
              );
            }

            final repo = snapshot.data!;
            final allGrades = repo.getCachedGrades(termId: _selectedTermId);

            return Column(
              children: [
                // Semester Filter Dropdown - Always show if terms available
                if (_availableTerms.isNotEmpty)
                  _buildSemesterFilter(colorScheme),

                // Grades List or Empty State
                Expanded(
                  child: allGrades.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.school_outlined,
                                size: 64,
                                color:
                                    colorScheme.primary.withValues(alpha: 0.5),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                l10n.noGradesFound,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: colorScheme.onSurface
                                      .withValues(alpha: 0.6),
                                ),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          itemCount: allGrades.length,
                          itemBuilder: (context, index) {
                            final grade = allGrades[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: GradeCard(
                                grade: grade,
                                onTap: () async {
                                  // Mark as seen when expanded
                                  await repo.markGradeAsSeen(
                                    grade.courseCode,
                                    grade.termId,
                                  );
                                  setState(
                                      () {}); // Refresh to remove "new" indicator
                                },
                              ),
                            );
                          },
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSemesterFilter(ColorScheme colorScheme) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.white,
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
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: colorScheme.primary.withValues(alpha: 0.2),
                ),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedTermId,
                  isExpanded: true,
                  icon: Icon(Icons.arrow_drop_down, color: colorScheme.primary),
                  items: _availableTerms.map((term) {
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
                    setState(() {
                      _selectedTermId = value;
                    });
                    // Refresh grades when semester changes
                    _refreshGrades();
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
