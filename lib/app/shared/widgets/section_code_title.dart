import 'package:flutter/material.dart';
import 'package:kainato_portfolio/core/theme/app_theme.dart';

/// A small code-comment label with an optional section heading and detail.
class SectionCodeTitle extends StatelessWidget {
  const SectionCodeTitle({
    super.key,
    required this.label,
    this.title,
    this.description,
    this.trailing,
  });

  final String label;
  final String? title;
  final String? description;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.extension<AppThemeTokens>();
    final labelStyle = tokens?.labelCode ?? theme.textTheme.labelMedium;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '// $label',
                style: labelStyle?.copyWith(color: theme.colorScheme.primary),
              ),
              if (title case final heading?) ...[
                const SizedBox(height: 6),
                Text(heading, style: theme.textTheme.headlineSmall),
              ],
              if (description case final detail?) ...[
                const SizedBox(height: 6),
                Text(detail, style: theme.textTheme.bodySmall),
              ],
            ],
          ),
        ),
        if (trailing != null) ...[const SizedBox(width: 16), trailing!],
      ],
    );
  }
}
