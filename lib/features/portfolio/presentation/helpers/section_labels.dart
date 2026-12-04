import 'package:kainato_portfolio/core/localization/app_locale.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/navigation_providers.dart';

String sectionLabel(HudStrings strings, HudSection section) {
  switch (section) {
    case HudSection.profile:
      return strings.tabProfile;
    case HudSection.quests:
      return strings.tabQuests;
    case HudSection.projects:
      return strings.tabProjects;
    case HudSection.skills:
      return strings.tabSkills;
  }
}

String portalLabel(HudStrings strings, HudSection section) {
  switch (section) {
    case HudSection.profile:
      return strings.portalProfile;
    case HudSection.quests:
      return strings.portalQuests;
    case HudSection.projects:
      return strings.portalProjects;
    case HudSection.skills:
      return strings.portalSkills;
  }
}
