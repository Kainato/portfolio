import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kainato_portfolio/features/portfolio/domain/entities/cv_profile.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/panels/profile_panel.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/panels/projects_panel.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/panels/quests_panel.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/panels/skills_panel.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/navigation_providers.dart';

class SectionPanel extends ConsumerWidget {
  const SectionPanel({
    super.key,
    required this.profile,
    required this.section,
    required this.isMobile,
  });

  final CvProfile profile;
  final HudSection section;
  final bool isMobile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    switch (section) {
      case HudSection.profile:
        return ProfilePanel(profile: profile, isMobile: isMobile);
      case HudSection.quests:
        return QuestsPanel(profile: profile, isMobile: isMobile);
      case HudSection.projects:
        return ProjectsPanel(profile: profile, isMobile: isMobile);
      case HudSection.skills:
        return SkillsPanel(profile: profile, isMobile: isMobile);
    }
  }
}
