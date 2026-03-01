import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/module_guard.dart';
import '../../../../l10n/generated/app_localizations.dart';
import 'controllers/student_file_controller.dart';
import 'student_file_detail_screen.dart';

/// Hub screen for the Student File module.
///
/// This is a deliberately "Dumb" UI – it renders whatever
/// [StudentFileController] provides via [StudentFileMenuUiItem] without
/// knowing anything about the underlying data structure, icons, or business
/// logic. All mapping decisions live in the Controller.
class StudentFileScreen extends ConsumerWidget {
  const StudentFileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(studentFileControllerProvider);

    // Background refresh failure → SnackBar (preserves existing data in state)
    ref.listen(studentFileControllerProvider, (_, next) {
      if (next is AsyncError && next.hasValue) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.errorWithDetail(next.error.toString())),
            backgroundColor: theme.colorScheme.error,
          ),
        );
      }
    });

    return ModuleGuard(
      moduleKey: 'student_file',
      child: Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: Text(l10n.studentFileTitle),
        elevation: 0,
        backgroundColor: theme.colorScheme.surface,
        foregroundColor: theme.colorScheme.onSurface,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Clear Cache & Refresh (Debug)',
            onPressed: () {
              ref
                  .read(studentFileControllerProvider.notifier)
                  .clearCacheAndRefresh();
            },
          ),
        ],
      ),
      body: SafeArea(
        child: state.when(
          data: (items) => _buildMenuList(context, ref, items, theme, l10n),
          loading: () => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircularProgressIndicator(),
                const SizedBox(height: 16),
                Text(l10n.studentFileLoading),
              ],
            ),
          ),
          error: (error, _) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline,
                    size: 48, color: theme.colorScheme.error),
                const SizedBox(height: 16),
                Text(
                  l10n.errorWithDetail(error.toString()),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () => ref
                      .read(studentFileControllerProvider.notifier)
                      .refresh(),
                  icon: const Icon(Icons.refresh),
                  label: Text(l10n.retryButton),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: theme.colorScheme.onPrimary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ));
  }

  Widget _buildMenuList(
    BuildContext context,
    WidgetRef ref,
    List<StudentFileMenuUiItem> items,
    ThemeData theme,
    AppLocalizations l10n,
  ) {
    return RefreshIndicator(
      onRefresh: () =>
          ref.read(studentFileControllerProvider.notifier).refresh(),
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return _StudentFileMenuTile(item: item, theme: theme, l10n: l10n);
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Private tile widget – extracted to keep build methods lean
// ---------------------------------------------------------------------------

class _StudentFileMenuTile extends StatelessWidget {
  const _StudentFileMenuTile({
    required this.item,
    required this.theme,
    required this.l10n,
  });

  final StudentFileMenuUiItem item;
  final ThemeData theme;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: theme.colorScheme.outlineVariant.withOpacity(0.5),
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: Icon(
          item.icon,
          color: theme.colorScheme.primary,
          size: 28,
        ),
        title: Text(
          item.title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.onSurface,
          ),
        ),
        subtitle: item.isEmpty
            ? Text(
                l10n.noRecords,
                style: TextStyle(color: theme.colorScheme.outline),
              )
            : null,
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => StudentFileDetailScreen(
                title: item.title,
                data: item.data,
                isList: item.isList,
              ),
            ),
          );
        },
      ),
    );
  }
}
