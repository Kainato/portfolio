import 'package:flutter/material.dart';

import '../theme/app_radii.dart';
import '../theme/app_spacing.dart';
import '../theme/app_theme_tokens.dart';

class TimelineItem extends StatelessWidget {
  const TimelineItem({
    required this.title,
    required this.role,
    required this.period,
    required this.description,
    this.details,
    this.isCurrent = false,
    this.isLast = false,
    super.key,
  });

  final String title;
  final String role;
  final String period;
  final String description;
  final Widget? details;
  final bool isCurrent;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final markerColor = isCurrent
        ? theme.extension<PortfolioThemeTokens>()!.success
        : theme.colorScheme.primary;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 24,
            child: Column(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  margin: const EdgeInsets.only(top: AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: markerColor,
                    shape: BoxShape.circle,
                    boxShadow: isCurrent
                        ? [BoxShadow(color: markerColor.withValues(alpha: 0.35), blurRadius: 10)]
                        : null,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1,
                      color: theme.colorScheme.outline,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: AppSpacing.md),
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: AppRadii.cardBorder,
                border: Border.all(color: theme.colorScheme.outline),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: AppSpacing.md,
                    runSpacing: AppSpacing.xs,
                    children: [
                      Text(title, style: theme.textTheme.titleLarge),
                      Text(period, style: theme.textTheme.labelSmall),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(role, style: theme.textTheme.labelLarge?.copyWith(color: theme.colorScheme.primary)),
                  const SizedBox(height: AppSpacing.md),
                  Text(description, style: theme.textTheme.bodyMedium),
                  if (details != null) ...[
                    const SizedBox(height: AppSpacing.md),
                    details!,
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
