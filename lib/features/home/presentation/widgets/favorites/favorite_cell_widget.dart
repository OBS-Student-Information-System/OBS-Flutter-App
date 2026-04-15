import 'package:flutter/material.dart';

class FavoriteCellWidget extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  final bool isAdd;

  const FavoriteCellWidget.module({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  }) : isAdd = false;

  const FavoriteCellWidget.add({
    super.key,
    required this.label,
    required this.onTap,
  })  : icon = Icons.add_rounded,
        color = Colors.transparent,
        isAdd = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final iconColor = isAdd ? theme.colorScheme.primary : color;
    final background =
        isAdd ? theme.colorScheme.surface : color.withValues(alpha: 0.12);

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isAdd
                    ? theme.colorScheme.outline.withValues(alpha: 0.5)
                    : Colors.transparent,
                width: 1.2,
              ),
            ),
            child: Icon(icon, size: 24, color: iconColor),
          ),
          const SizedBox(height: 8),
          Flexible(
            fit: FlexFit.loose,
            child: Text(
              label,
              style: theme.textTheme.labelSmall?.copyWith(
                fontSize: 11,
                color: isAdd ? theme.colorScheme.onSurfaceVariant : iconColor,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
