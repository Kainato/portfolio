import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kainato_portfolio/core/external_links/external_links.dart';
import 'package:kainato_portfolio/core/localization/app_locale.dart';
import 'package:kainato_portfolio/core/theme/hud_theme.dart';
import 'package:kainato_portfolio/core/theme/hud_tokens.dart';
import 'package:kainato_portfolio/features/portfolio/domain/entities/cv_profile.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/portfolio_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/preferences_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/widgets/fluxo_project_gallery.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/widgets/hud_cards.dart';
import 'package:material_ui/material_ui.dart';

class ProjectsPanel extends ConsumerWidget {
  const ProjectsPanel({
    super.key,
    required this.profile,
    required this.isMobile,
  });

  final CvProfile profile;
  final bool isMobile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hudColors;
    final text = context.hudText;
    final locale = ref.watch(localeProvider);
    final strings = HudStrings(locale, ref.watch(cvEnTranslationsProvider));
    final projects = profile.projects.take(5).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FluxoProjectGallery(isEnglish: locale == AppLocale.en),
        const SizedBox(height: HudTokens.section),
        Text(
          strings.inventoryTitle,
          style: text.headlineMd.copyWith(color: colors.primary),
        ),
        const SizedBox(height: HudTokens.gutterXs),
        Text(
          strings.equippedItems(projects.length),
          style: text.monoSm.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: HudTokens.gutterMd),
        LayoutBuilder(
          builder: (context, constraints) {
            final crossAxisCount =
                constraints.maxWidth >= HudTokens.gridBreakpoint
                ? 3
                : constraints.maxWidth >= 640
                ? 2
                : 1;

            Widget buildCard(int index) {
              final project = projects[index];
              return InventoryCard(
                title: strings.translateCvText(project.title),
                stack: strings.translateCvText(project.stack),
                summary: strings.translateCvText(project.summary),
                bullets: project.bullets
                    .take(2)
                    .map(strings.translateCvText)
                    .toList(),
                actionLabel: strings.projectActionLabel(
                  project.url,
                  project.title,
                ),
                uri: project.url.isNotEmpty ? externalUri(project.url) : null,
              );
            }

            if (crossAxisCount == 1) {
              return Column(
                children: [
                  for (var i = 0; i < projects.length; i++) ...[
                    buildCard(i),
                    const SizedBox(height: HudTokens.gutterSm),
                  ],
                ],
              );
            }

            return GridView.builder(
              itemCount: projects.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                mainAxisSpacing: HudTokens.gutterSm,
                crossAxisSpacing: HudTokens.gutterSm,
                childAspectRatio: 1.15,
              ),
              itemBuilder: (context, index) => buildCard(index),
            );
          },
        ),
      ],
    );
  }
}
