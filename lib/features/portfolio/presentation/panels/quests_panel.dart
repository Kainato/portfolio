import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kainato_portfolio/core/localization/app_locale.dart';
import 'package:kainato_portfolio/core/theme/hud_theme.dart';
import 'package:kainato_portfolio/core/theme/hud_tokens.dart';
import 'package:kainato_portfolio/features/portfolio/domain/entities/cv_profile.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/portfolio_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/preferences_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/widgets/hud_cards.dart';

class QuestsPanel extends ConsumerWidget {
  const QuestsPanel({super.key, required this.profile, required this.isMobile});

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

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          strings.questLogTitle,
          style: text.headlineMd.copyWith(color: colors.primary),
        ),
        const SizedBox(height: HudTokens.gutterXs),
        Text(
          strings.missionsCleared(profile.experiences.length),
          style: text.monoSm.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: HudTokens.gutterMd),
        ...profile.experiences.asMap().entries.map((entry) {
          final index = entry.key;
          final exp = entry.value;
          final tags = _buildExperienceTags(exp);
          return Padding(
            padding: const EdgeInsets.only(bottom: HudTokens.gutterSm),
            child: QuestLogCard(
              order: index + 1,
              isActive: exp.isActive,
              title:
                  '${strings.translateCvText(exp.role)} • ${strings.translateCvText(exp.company)}',
              period: strings.translateCvText(exp.period),
              tags: tags,
              bullets: exp.bullets.map(strings.translateCvText).toList(),
              maxBullets: isMobile ? 3 : 5,
            ),
          );
        }),
      ],
    );
  }
}

List<String> _buildExperienceTags(CvExperience exp) {
  final source = '${exp.role} ${exp.company} ${exp.bullets.join(' ')}'
      .toLowerCase();
  final tags = <String>[];

  void match(String key, String tag) {
    if (source.contains(key) && !tags.contains(tag)) {
      tags.add(tag);
    }
  }

  match('flutter', 'Flutter');
  match('dart', 'Dart');
  match('riverpod', 'Riverpod');
  match('mobx', 'MobX');
  match('provider', 'Provider');
  match('getx', 'GetX');
  match('dio', 'Dio');
  match('laravel', 'Laravel');
  match('filament', 'Filament');
  match('docker', 'Docker');
  match('firebase', 'Firebase');
  match('jira', 'Jira');
  match('scrum', 'Scrum');
  match('kanban', 'Kanban');
  match('github actions', 'CI/CD');

  return tags.take(5).toList();
}
