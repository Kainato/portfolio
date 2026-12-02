import 'package:flutter/material.dart';

import '../theme/app_radii.dart';
import '../theme/app_spacing.dart';
import 'app_buttons.dart';
import 'technology_chip.dart';

@immutable
class ProjectMetric {
  const ProjectMetric({required this.value, required this.label});

  final String value;
  final String label;
}

class ProjectCard extends StatelessWidget {
  const ProjectCard({
    required this.category,
    required this.title,
    required this.description,
    required this.technologies,
    this.metrics = const [],
    this.preview,
    this.actionLabel,
    this.onAction,
    this.onTap,
    super.key,
  });

  final String category;
  final String title;
  final String description;
  final List<String> technologies;
  final List<ProjectMetric> metrics;
  final Widget? preview;
  final String? actionLabel;
  final VoidCallback? onAction;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final content = _ProjectDetails(
              category: category,
              title: title,
              description: description,
              technologies: technologies,
              metrics: metrics,
              actionLabel: actionLabel,
              onAction: onAction,
            );
            if (preview == null) {
              return Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: content,
              );
            }

            final isCompact = constraints.maxWidth < 680;
            final previewPanel = ClipRRect(
              borderRadius: AppRadii.cardBorder,
              child: ColoredBox(
                color: theme.scaffoldBackgroundColor,
                child: preview!,
              ),
            );
            if (isCompact) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: content,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      0,
                      AppSpacing.lg,
                      AppSpacing.lg,
                    ),
                    child: previewPanel,
                  ),
                ],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 6,
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: content,
                  ),
                ),
                Expanded(
                  flex: 5,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      0,
                      AppSpacing.lg,
                      AppSpacing.lg,
                      AppSpacing.lg,
                    ),
                    child: previewPanel,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ProjectDetails extends StatelessWidget {
  const _ProjectDetails({
    required this.category,
    required this.title,
    required this.description,
    required this.technologies,
    required this.metrics,
    required this.actionLabel,
    required this.onAction,
  });

  final String category;
  final String title;
  final String description;
  final List<String> technologies;
  final List<ProjectMetric> metrics;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '// $category',
          style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.primary),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(title, style: theme.textTheme.headlineSmall),
        const SizedBox(height: AppSpacing.sm),
        Text(description, style: theme.textTheme.bodyMedium),
        if (metrics.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.sm,
            children: [
              for (final metric in metrics)
                _ProjectMetricView(metric: metric),
            ],
          ),
        ],
        if (technologies.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final technology in technologies)
                TechnologyChip(label: technology),
            ],
          ),
        ],
        if (actionLabel != null) ...[
          const SizedBox(height: AppSpacing.lg),
          SecondaryButton(
            label: actionLabel!,
            onPressed: onAction,
            icon: Icons.arrow_forward,
          ),
        ],
      ],
    );
  }
}

class _ProjectMetricView extends StatelessWidget {
  const _ProjectMetricView({required this.metric});

  final ProjectMetric metric;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          metric.value,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(metric.label, style: theme.textTheme.labelSmall),
      ],
    );
  }
}
