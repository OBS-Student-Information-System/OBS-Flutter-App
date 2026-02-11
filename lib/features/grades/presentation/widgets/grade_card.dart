import 'package:flutter/material.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/grade.dart';

class GradeCard extends StatefulWidget {
  final Grade grade;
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
    final statusColor = _getStatusColor(colorScheme);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Left Status Strip (4px colored bar)
              Container(
                width: 4,
                color: statusColor,
              ),

              // Main Content
              Expanded(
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
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFFFF6B35), // clr_accent (orange)
                            ),
                          )
                        : null,
                    title: Text(
                      widget.grade.courseName,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1F2937), // clr_text_main
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        _buildGradeSummary(),
                        style: const TextStyle(
                          fontSize: 13,
                          fontFamily: 'monospace',
                          color: Color(0xFF6B7280), // clr_text_sub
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
            ],
          ),
        ),
      ),
    );
  }

  /// Build grade summary for collapsed state (V: 60 • F: 80 • B: --)
  String _buildGradeSummary() {
    final parts = <String>[];

    if (widget.grade.midterm != null) {
      parts.add('V: ${widget.grade.midterm}');
    } else {
      parts.add('V: --');
    }

    if (widget.grade.finalExam != null) {
      parts.add('F: ${widget.grade.finalExam}');
    } else {
      parts.add('F: --');
    }

    if (widget.grade.makeup != null) {
      parts.add('B: ${widget.grade.makeup}');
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

  Color _getStatusColor(ColorScheme colorScheme) {
    switch (widget.grade.status) {
      case GradeStatus.passed:
        return const Color(0xFF2ECC71); // clr_success (green)
      case GradeStatus.failed:
        return const Color(0xFFEF4444); // clr_error (red)
      case GradeStatus.pending:
        return colorScheme.primary; // clr_primary (blue)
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
