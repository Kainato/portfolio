import 'package:flutter/material.dart';
import 'package:kainato_portfolio/core/theme/app_theme.dart';

/// A compact monospace tag for a technology or other short classification.
class TechnologyChip extends StatelessWidget {
  const TechnologyChip({super.key, required this.label, this.leading});

  final String label;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.extension<AppThemeTokens>();
    final colors = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(tokens?.radiusSm ?? 6),
        border: Border.all(
          color: tokens?.structuralBorder ?? colors.outlineVariant,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leading != null) ...[leading!, const SizedBox(width: 6)],
          Text(
            label,
            style: (tokens?.codeSmall ?? theme.textTheme.labelSmall)?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
