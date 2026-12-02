import 'package:flutter/material.dart';

import '../theme/app_radii.dart';
import '../theme/app_spacing.dart';

class TechnologyChip extends StatelessWidget {
  const TechnologyChip({required this.label, super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: AppRadii.microBorder,
        border: Border.all(color: theme.colorScheme.outline),
      ),
      child: Text(label, style: theme.textTheme.labelSmall),
    );
  }
}
