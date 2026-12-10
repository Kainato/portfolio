import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kainato_portfolio/core/localization/app_locale.dart';
import 'package:kainato_portfolio/core/theme/hud_theme.dart';
import 'package:kainato_portfolio/core/theme/hud_tokens.dart';
import 'package:kainato_portfolio/features/portfolio/domain/entities/cv_profile.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/portfolio_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/preferences_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/widgets/fluxo_services_panel.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/widgets/hud_cards.dart';
import 'package:material_ui/material_ui.dart';

class SkillsPanel extends ConsumerWidget {
  const SkillsPanel({super.key, required this.profile, required this.isMobile});

  final CvProfile profile;
  final bool isMobile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hudColors;
    final text = context.hudText;
    final strings = HudStrings(
      ref.watch(localeProvider),
      ref.watch(cvEnTranslationsProvider),
    );
    final management = profile.technicalSkills
        .where(
          (category) =>
              category.category.toLowerCase().contains('gest') ||
              category.category.toLowerCase().contains('metod'),
        )
        .expand((category) => category.items)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const FluxoServicesPanel(),
        const SizedBox(height: HudTokens.section),
        Text(
          strings.skillTreeTitle,
          style: text.headlineMd.copyWith(color: colors.primary),
        ),
        const SizedBox(height: HudTokens.gutterMd),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final crossAxisCount = width >= HudTokens.gridBreakpoint
                ? 3
                : width >= 640
                ? 2
                : 1;
            final cards = [
              InfoCard(
                title: strings.techStackCardTitle,
                body: profile.technicalSkills
                    .take(6)
                    .map(
                      (skill) =>
                          '• ${strings.translateCvText(skill.category)}: ${skill.items.take(4).map(strings.translateCvText).join(', ')}',
                    )
                    .join('\n'),
              ),
              InfoCard(
                title: strings.educationCardTitle,
                body: [
                  ...profile.education.map(
                    (e) => '• ${strings.translateCvText(e.rawText)}',
                  ),
                  ...profile.certificationGroups.map(
                    (group) =>
                        '• ${strings.translateCvText(group.title)} (${group.items.length})',
                  ),
                ].join('\n'),
              ),
              InfoCard(
                title: strings.languagesCardTitle,
                body: [
                  ...profile.languages.map(
                    (lang) =>
                        '• ${strings.translateCvText(lang.name)}: ${strings.translateCvText(lang.level)}',
                  ),
                  if (management.isNotEmpty) ...[
                    '• ${strings.managementLabel}: ${management.map(strings.translateCvText).join(', ')}',
                  ],
                ].join('\n'),
              ),
            ];

            if (crossAxisCount == 1) {
              return Column(
                children: [
                  for (final card in cards) ...[
                    card,
                    const SizedBox(height: HudTokens.gutterSm),
                  ],
                ],
              );
            }

            return GridView.builder(
              itemCount: cards.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                mainAxisSpacing: HudTokens.gutterSm,
                crossAxisSpacing: HudTokens.gutterSm,
                childAspectRatio: 1.05,
              ),
              itemBuilder: (context, index) => cards[index],
            );
          },
        ),
      ],
    );
  }
}
