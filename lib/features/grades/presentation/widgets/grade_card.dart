import 'package:flutter/material.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../core/theme/theme_generator.dart';
import '../../domain/entities/grade_entity.dart';

class GradeCard extends StatefulWidget {
  final GradeEntity grade;
  final VoidCallback? onTap;

  const GradeCard({
    super.key,
    required this.grade,
    this.onTap,
  });

  @override
  State<GradeCard> createState() => _GradeCardState();
}

class _GradeCardState extends State<GradeCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Status color for left border strip
    final statusColor = _getStatusColor(colorScheme, theme.appColors);

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border(
          left: BorderSide(color: statusColor, width: 4),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(12),
          bottomRight: Radius.circular(12),
        ),
        child: Theme(
          data: theme.copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            tilePadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            childrenPadding: const EdgeInsets.only(
              left: 16,
              right: 16,
              bottom: 16,
            ),
            onExpansionChanged: (expanded) {
              setState(() => _isExpanded = expanded);
              if (expanded && widget.onTap != null) {
                widget.onTap!();
              }
            },
            leading: widget.grade.isNew
                ? Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: theme.appColors.special, // Special/Gold or Accent
                    ),
                  )
                : null,
            title: Text(
              widget.grade.courseName,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurface,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                _buildGradeSummary(),
                style: TextStyle(
                  fontSize: 13,
                  fontFamily: 'monospace',
                  color: colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Letter Grade Badge
                if (widget.grade.letterGrade != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      widget.grade.letterGrade!,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                const SizedBox(width: 8),
                Icon(
                  _isExpanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: colorScheme.primary,
                ),
              ],
            ),
            children: [
              _buildExpandedContent(colorScheme),
            ],
          ),
        ),
      ),
    );
  }

  /// Build grade summary for collapsed state (V: 60 • F: 80 • B: --)
  String _buildGradeSummary() {
    final l10n = AppLocalizations.of(context)!;
    final parts = <String>[];

    if (widget.grade.midterm != null) {
      parts.add('${l10n.midtermAbbr}: ${widget.grade.midterm}');
    } else {
      parts.add('${l10n.midtermAbbr}: --');
    }

    if (widget.grade.finalExam != null) {
      parts.add('${l10n.finalAbbr}: ${widget.grade.finalExam}');
    } else {
      parts.add('${l10n.finalAbbr}: --');
    }

    if (widget.grade.makeup != null) {
      parts.add('${l10n.makeupAbbr}: ${widget.grade.makeup}');
    }

    return parts.join(' • ');
  }

  /// Build expanded content with detailed breakdown
  Widget _buildExpandedContent(ColorScheme colorScheme) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB), // Slightly darker background
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Course Code
          _buildDetailRow(
            l10n.courseCodeLabel,
            widget.grade.courseCode,
            colorScheme,
          ),
          const SizedBox(height: 8),

          // Midterm
          if (widget.grade.midterm != null)
            _buildDetailRow(
              l10n.midtermLabel,
              widget.grade.midterm!,
              colorScheme,
            ),

          // Final
          if (widget.grade.finalExam != null)
            _buildDetailRow(
              l10n.finalLabel,
              widget.grade.finalExam!,
              colorScheme,
            ),

          // Makeup
          if (widget.grade.makeup != null)
            _buildDetailRow(
              l10n.makeupLabel,
              widget.grade.makeup!,
              colorScheme,
            ),

          // Letter Grade (if available)
          if (widget.grade.letterGrade != null) ...[
            const Divider(height: 16),
            _buildDetailRow(
              l10n.letterGradeLabel,
              widget.grade.letterGrade!,
              colorScheme,
              isBold: true,
            ),
          ],

          // Fetched timestamp
          if (widget.grade.fetchedAt != null) ...[
            const SizedBox(height: 8),
            Text(
              _formatTimestamp(widget.grade.fetchedAt!),
              style: const TextStyle(
                fontSize: 11,
                color: Color(0xFF9CA3AF),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDetailRow(
    String label,
    String value,
    ColorScheme colorScheme, {
    bool isBold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: colorScheme.onSurface.withValues(alpha: 0.7),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
              color: colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(ColorScheme colorScheme, AppColors appColors) {
    switch (widget.grade.status) {
      case GradeStatus.passed:
        return appColors.success;
      case GradeStatus.failed:
        return colorScheme.error;
      case GradeStatus.pending:
        return colorScheme.primary;
    }
  }

  String _formatTimestamp(DateTime timestamp) {
    final l10n = AppLocalizations.of(context)!;
    final now = DateTime.now();
    final diff = now.difference(timestamp);

    if (diff.inMinutes < 60) {
      return l10n.updatedMinutesAgo(diff.inMinutes);
    } else if (diff.inHours < 24) {
      return l10n.updatedHoursAgo(diff.inHours);
    } else {
      final dateStr = '${timestamp.day}/${timestamp.month}/${timestamp.year}';
      return l10n.updatedAtDate(dateStr);
    }
  }
}
