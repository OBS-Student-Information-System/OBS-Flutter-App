import 'package:flutter/material.dart';
import '../../../../../l10n/generated/app_localizations.dart';

class YoksisBanner extends StatefulWidget {
  const YoksisBanner({super.key});

  @override
  State<YoksisBanner> createState() => _YoksisBannerState();
}

class _YoksisBannerState extends State<YoksisBanner> {
  bool _isVisible = true;

  @override
  Widget build(BuildContext context) {
    if (!_isVisible) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return MergeSemantics(
      child: Semantics(
        container: true,
        label: l10n.yoksisBannerText,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: theme.colorScheme.tertiaryContainer.withOpacity(0.4),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: theme.colorScheme.tertiary.withOpacity(0.3),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ExcludeSemantics(
                child: Icon(
                  Icons.info_outline,
                  color: theme.colorScheme.tertiary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.yoksisBannerText,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Semantics(
                button: true,
                label: 'Bilgi bandını kapat',
                onTapHint: 'Bilgilendirme bandını gizlemek için çift dokunun',
                child: GestureDetector(
                  onTap: () {
                    setState(() => _isVisible = false);
                  },
                  child: ExcludeSemantics(
                    child: Icon(
                      Icons.close,
                      color: theme.colorScheme.onSurfaceVariant.withOpacity(0.5),
                      size: 20,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
