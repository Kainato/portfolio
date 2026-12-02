import 'package:flutter/material.dart';

import '../theme/app_radii.dart';
import '../theme/app_spacing.dart';
import '../theme/app_theme_tokens.dart';

class BrowserWindow extends StatelessWidget {
  const BrowserWindow({
    required this.address,
    required this.child,
    this.headerActions = const [],
    super.key,
  });

  final String address;
  final Widget child;
  final List<Widget> headerActions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: AppRadii.cardBorder,
        border: Border.all(color: theme.colorScheme.outline),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                const _WindowDots(),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: theme.scaffoldBackgroundColor,
                      borderRadius: AppRadii.microBorder,
                    ),
                    child: Text(address, style: theme.textTheme.labelSmall),
                  ),
                ),
                ...headerActions,
              ],
            ),
          ),
          Divider(height: 1, color: theme.colorScheme.outline),
          Expanded(child: child),
        ],
      ),
    );
  }
}

class _WindowDots extends StatelessWidget {
  const _WindowDots();

  @override
  Widget build(BuildContext context) => Row(
        children: [
          for (final color in [
            Theme.of(context).colorScheme.error,
            Theme.of(context).colorScheme.secondary,
            Theme.of(context).extension<PortfolioThemeTokens>()!.success,
          ]) ...[
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            const SizedBox(width: AppSpacing.xs),
          ],
        ],
      );
}
