import 'package:flutter/material.dart';
import '../../../../core/utils/string_extensions.dart';

class StudentFileDetailScreen extends StatelessWidget {
  final String title;
  final dynamic data;
  final bool isList;

  const StudentFileDetailScreen({
    super.key,
    required this.title,
    required this.data,
    required this.isList,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: Text(title),
        elevation: 0,
        backgroundColor: theme.colorScheme.surface,
        foregroundColor: theme.colorScheme.onSurface,
      ),
      body: SafeArea(
        child: _buildContent(theme),
      ),
    );
  }

  Widget _buildContent(ThemeData theme) {
    if (isList) {
      final listData = data as List;
      if (listData.isEmpty) {
        return _buildEmptyState(theme, 'Kayıt bulunamadı');
      }

      return ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: listData.length,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final item = listData[index] as Map<String, dynamic>;
          return _buildDataCard(theme, item);
        },
      );
    } else {
      final mapData = data as Map<String, dynamic>;
      if (mapData.isEmpty) {
        return _buildEmptyState(theme, 'Kayıt bulunamadı');
      }
      return SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: _buildDataCard(theme, mapData),
      );
    }
  }

  Widget _buildEmptyState(ThemeData theme, String message) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.inventory_2_outlined,
              size: 60, color: theme.colorScheme.outline),
          const SizedBox(height: 16),
          Text(
            message,
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.outline,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDataCard(ThemeData theme, Map<String, dynamic> item) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: theme.colorScheme.outlineVariant.withOpacity(0.5),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: item.entries.map((entry) {
            final keyStr = entry.key.toTitleCase();
            final valueStr = entry.value?.toString() ?? '-';

            // Skip empty or useless properties visually if we want, currently displaying all
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(
                      keyStr,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Text(
                      valueStr.isEmpty ? '-' : valueStr,
                      textAlign: TextAlign.end,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
