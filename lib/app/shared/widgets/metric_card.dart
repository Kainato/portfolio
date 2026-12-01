import 'package:flutter/material.dart';
import 'package:kainato_portfolio/core/theme/app_theme.dart';

/// A bordered metric surface with a prominent value and supporting labels.
class MetricCard extends StatelessWidget {
  const MetricCard({
    super.key,
    required this.value,
    required this.label,
    this.detail,
    this.accentColor,
    this.padding,
  });

  final String value;
  final String label;
  final String? detail;
  final Color? accentColor;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.extension<AppThemeTokens>();
    final colors = theme.colorScheme;

    return Container(
      constraints: const BoxConstraints(minWidth: 120),
      padding: padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(tokens?.radiusMd ?? 12),
        border: Border.all(
          color: tokens?.structuralBorder ?? colors.outlineVariant,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: accentColor ?? colors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(label, style: theme.textTheme.titleSmall),
          if (detail case final note?) ...[
            const SizedBox(height: 8),
            Text(note, style: theme.textTheme.bodySmall),
          ],
        ],
      ),
    );
  }
}
