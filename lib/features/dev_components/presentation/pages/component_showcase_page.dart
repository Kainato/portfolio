import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/l10n/locale_provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radii.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_buttons.dart';
import '../../../../core/widgets/app_footer.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/browser_window.dart';
import '../../../../core/widgets/code_card.dart';
import '../../../../core/widgets/metric_card.dart';
import '../../../../core/widgets/phone_frame.dart';
import '../../../../core/widgets/project_card.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../../core/widgets/technical_background.dart';
import '../../../../core/widgets/technology_chip.dart';
import '../../../../core/widgets/timeline_item.dart';

class ComponentShowcasePage extends ConsumerWidget {
  const ComponentShowcasePage({super.key});

  static const _mainSample = '''void main() {
  usePathUrlStrategy();
  runApp(const ProviderScope(child: PortfolioApp()));
}''';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      body: TechnicalBackground(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTopBar(
                brand: 'Kainato',
                selectedPath: '/dev/components',
                menuTooltip: localizations.componentMenu,
                items: [
                  AppNavItem(label: localizations.homeTitle, path: '/'),
                  AppNavItem(
                    label: localizations.componentNavProjects,
                    path: '/projects/mundos',
                  ),
                  AppNavItem(
                    label: localizations.experienceTitle,
                    path: '/experience',
                  ),
                  AppNavItem(
                    label: localizations.componentNavLab,
                    path: '/dev/components',
                  ),
                ],
                onNavigate: (item) => context.go(item.path),
                actions: [
                  TextButton(
                    onPressed: ref.read(localeProvider.notifier).toggleLocale,
                    child: Text(localizations.currentLanguage),
                  ),
                ],
              ),
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppSpacing.contentMaxWidth,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.gutterMobile,
                      vertical: AppSpacing.xl,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          localizations.componentShowcaseTitle,
                          style: theme.textTheme.displayMedium,
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 680),
                          child: Text(
                            localizations.componentShowcaseIntro,
                            style: theme.textTheme.bodyLarge,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.section),
                        SectionTitle(title: localizations.componentTokens),
                        const SizedBox(height: AppSpacing.md),
                        const _ColorTokens(),
                        const SizedBox(height: AppSpacing.section),
                        SectionTitle(title: localizations.componentMetrics),
                        const SizedBox(height: AppSpacing.md),
                        Wrap(
                          spacing: AppSpacing.md,
                          runSpacing: AppSpacing.md,
                          children: [
                            MetricCard(
                              value: '6+',
                              label: localizations.componentMetricYears,
                            ),
                            MetricCard(
                              value: '5,000+',
                              label: localizations.componentMetricDownloads,
                            ),
                            MetricCard(
                              value: '9',
                              label: localizations.componentMetricLocations,
                            ),
                            MetricCard(
                              value: '<5 min',
                              label: localizations.componentMetricReports,
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.section),
                        SectionTitle(title: localizations.componentActions),
                        const SizedBox(height: AppSpacing.md),
                        Wrap(
                          spacing: AppSpacing.md,
                          runSpacing: AppSpacing.md,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            PrimaryButton(
                              label: localizations.componentPrimaryAction,
                              icon: Icons.arrow_outward,
                              onPressed: () => context.go('/projects/mundos'),
                            ),
                            SecondaryButton(
                              label: localizations.componentSecondaryAction,
                              icon: Icons.work_outline,
                              onPressed: () => context.go('/experience'),
                            ),
                            const TechnologyChip(label: 'Flutter'),
                            const TechnologyChip(label: 'Dart'),
                            const TechnologyChip(label: 'Riverpod'),
                            const TechnologyChip(label: 'Clean Architecture'),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.section),
                        SectionTitle(title: localizations.componentProjects),
                        const SizedBox(height: AppSpacing.md),
                        ProjectCard(
                          category: localizations.componentCategory,
                          title: localizations.componentProjectTitle,
                          description: localizations.componentProjectDescription,
                          technologies: const [
                            'Flutter',
                            'Laravel',
                            'Filament',
                            'MySQL',
                          ],
                          metrics: [
                            ProjectMetric(
                              value: '3',
                              label: localizations.componentMetricSystems,
                            ),
                            ProjectMetric(
                              value: '9',
                              label: localizations.componentMetricLocations,
                            ),
                            ProjectMetric(
                              value: '3,000+',
                              label: localizations.componentMetricProfiles,
                            ),
                          ],
                          actionLabel: localizations.componentProjectAction,
                          onAction: () => context.go('/projects/mundos'),
                          preview: SizedBox(
                            height: 300,
                            child: BrowserWindow(
                              address: localizations.componentBrowserAddress,
                              child: Padding(
                                padding: const EdgeInsets.all(AppSpacing.lg),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      localizations.componentPreviewHeading,
                                      style: theme.textTheme.titleLarge,
                                    ),
                                    const SizedBox(height: AppSpacing.xs),
                                    Text(
                                      localizations.componentPreviewBody,
                                      style: theme.textTheme.bodySmall,
                                    ),
                                    const SizedBox(height: AppSpacing.lg),
                                    MetricCard(
                                      value: '3,000+',
                                      label: localizations.componentMetricProfiles,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.section),
                        SectionTitle(title: localizations.componentDevices),
                        const SizedBox(height: AppSpacing.md),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final phone = Center(
                              child: PhoneFrame(
                                child: Padding(
                                  padding: const EdgeInsets.all(AppSpacing.md),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        localizations.componentPhoneHeading,
                                        style: theme.textTheme.titleLarge,
                                      ),
                                      const SizedBox(height: AppSpacing.xs),
                                      Text(
                                        localizations.componentPhoneBody,
                                        style: theme.textTheme.bodySmall,
                                      ),
                                      const SizedBox(height: AppSpacing.md),
                                      MetricCard(
                                        value: '9',
                                        label: localizations.componentMetricLocations,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                            final browser = SizedBox(
                              height: 360,
                              child: BrowserWindow(
                                address: localizations.componentBrowserAddress,
                                child: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(AppSpacing.lg),
                                    child: MetricCard(
                                      value: '<5 min',
                                      label: localizations.componentMetricReports,
                                    ),
                                  ),
                                ),
                              ),
                            );
                            if (constraints.maxWidth < 700) {
                              return Column(
                                children: [
                                  phone,
                                  const SizedBox(height: AppSpacing.lg),
                                  browser,
                                ],
                              );
                            }
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                phone,
                                const SizedBox(width: AppSpacing.lg),
                                Expanded(child: browser),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: AppSpacing.section),
                        SectionTitle(title: localizations.componentCode),
                        const SizedBox(height: AppSpacing.md),
                        const CodeCard(
                          fileName: 'lib/main.dart',
                          code: _mainSample,
                        ),
                        const SizedBox(height: AppSpacing.section),
                        SectionTitle(title: localizations.componentTimeline),
                        const SizedBox(height: AppSpacing.md),
                        TimelineItem(
                          title: localizations.componentRoleCompany,
                          role: localizations.componentRoleTitle,
                          period: localizations.componentRolePeriod,
                          description: localizations.componentRoleDescription,
                          isCurrent: true,
                          details: const Wrap(
                            spacing: AppSpacing.sm,
                            runSpacing: AppSpacing.sm,
                            children: [
                              TechnologyChip(label: 'Flutter'),
                              TechnologyChip(label: 'Clean Architecture'),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.section),
                      ],
                    ),
                  ),
                ),
              ),
              AppFooter(
                brand: 'Kainato',
                copyright: localizations.componentCopyright,
                builtWith: localizations.componentBuiltWith,
                links: [
                  FooterLink(
                    label: localizations.componentGitHub,
                    uri: Uri.parse('https://github.com/Kainato'),
                  ),
                  FooterLink(
                    label: localizations.componentLinkedIn,
                    uri: Uri.parse('https://www.linkedin.com/in/kainato'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ColorTokens extends StatelessWidget {
  const _ColorTokens();

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final tokens = [
      (localizations.componentTokenBackground, AppColors.background),
      (localizations.componentTokenSurface, AppColors.surface),
      (localizations.componentTokenElevated, AppColors.elevated),
      (localizations.componentTokenBorder, AppColors.border),
      (localizations.componentTokenPrimary, AppColors.primary),
      (localizations.componentTokenStatus, AppColors.status),
    ];
    return Wrap(
      spacing: AppSpacing.md,
      runSpacing: AppSpacing.md,
      children: [
        for (final (label, color) in tokens)
          Container(
            width: 156,
            padding: const EdgeInsets.all(AppSpacing.sm),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: AppRadii.microBorder,
              border: Border.all(color: Theme.of(context).colorScheme.outline),
            ),
            child: Row(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: AppRadii.microBorder,
                    border: Border.all(color: Theme.of(context).colorScheme.outline),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(label, style: Theme.of(context).textTheme.labelSmall),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
