import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kainato_portfolio/core/localization/app_locale.dart';
import 'package:kainato_portfolio/core/theme/hud_theme.dart';
import 'package:kainato_portfolio/core/theme/hud_tokens.dart';
import 'package:kainato_portfolio/features/portfolio/domain/entities/cv_profile.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/portfolio_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/preferences_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/widgets/hud_cards.dart';

class ProfilePanel extends ConsumerWidget {
  const ProfilePanel({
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
    final strings = HudStrings(
      ref.watch(localeProvider),
      ref.watch(cvEnTranslationsProvider),
    );

    final titleStyle = text.titleLg.copyWith(color: colors.primary);
    final stackCategory = profile.technicalSkills.firstWhere(
      (skill) => skill.category.toLowerCase().contains('arquitetura'),
      orElse: () => const CvSkillCategory(category: 'Arquitetura', items: []),
    );
    final coreStack = stackCategory.items.isNotEmpty
        ? stackCategory.items.take(3).join(' • ')
        : 'Flutter • Riverpod • Clean Architecture';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(strings.playerDossierTitle, style: titleStyle),
        const SizedBox(height: HudTokens.gutterSm),
        LayoutBuilder(
          builder: (context, constraints) {
            final compact =
                constraints.maxWidth < HudTokens.profileCompactBreakpoint;
            if (compact) {
              return Column(
                children: [
                  HeroDossierCard(profile: profile),
                  const SizedBox(height: HudTokens.gutterSm),
                  StatusDossierCard(
                    profile: profile,
                    coreStack: coreStack,
                    isMobile: true,
                  ),
                ],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: HeroDossierCard(profile: profile)),
                const SizedBox(width: HudTokens.gutterSm),
                Expanded(
                  flex: 2,
                  child: StatusDossierCard(
                    profile: profile,
                    coreStack: coreStack,
                    isMobile: false,
                  ),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: HudTokens.gutterMd),
        Text(strings.softSkillsHeading, style: titleStyle),
        const SizedBox(height: HudTokens.gutterSm),
        ...profile.softSkills.map(
          (skill) => Padding(
            padding: const EdgeInsets.only(bottom: HudTokens.gutterSm),
            child: InfoCard(
              title: strings.translateCvText(skill.title),
              body: strings.translateCvText(skill.description),
            ),
          ),
        ),
      ],
    );
  }
}
