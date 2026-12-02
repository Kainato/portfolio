import 'package:flutter/material.dart';

import '../theme/app_radii.dart';
import '../theme/app_shadows.dart';
import '../theme/app_spacing.dart';

class PhoneFrame extends StatelessWidget {
  const PhoneFrame({required this.child, this.width = 236, super.key});

  final Widget child;
  final double width;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: width,
      child: AspectRatio(
        aspectRatio: 9 / 19.5,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor,
            borderRadius: AppRadii.phoneBorder,
            border: Border.all(color: theme.colorScheme.outline, width: 2),
            boxShadow: AppShadows.phone,
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
            child: ClipRRect(
              borderRadius: AppRadii.panelBorder,
              child: ColoredBox(
                color: theme.colorScheme.surface,
                child: Column(
                  children: [
                    const SizedBox(height: AppSpacing.xs),
                    Container(
                      width: 56,
                      height: 5,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.outline,
                        borderRadius: AppRadii.pillBorder,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Expanded(child: child),
                    const SizedBox(height: AppSpacing.sm),
                    Container(
                      width: 48,
                      height: 4,
                      decoration: BoxDecoration(
                        color: theme.textTheme.bodyMedium?.color,
                        borderRadius: AppRadii.pillBorder,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
