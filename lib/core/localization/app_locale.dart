import 'package:flutter/widgets.dart';
import 'package:kainato_portfolio/l10n/generated/app_localizations.dart';

/// Supported UI languages matching the HTML prototype's PT / EN switcher.
enum AppLocale {
  pt('PT'),
  en('EN');

  const AppLocale(this.code);
  final String code;
}

/// Provides bilingual HUD chrome labels and English counterparts for
/// Portuguese strings parsed from `assets/cv.md`.
class HudStrings {
  HudStrings(this.locale, this._cvEn)
    : _l10n = lookupAppLocalizations(Locale(locale.name));

  final AppLocale locale;
  final AppLocalizations _l10n;
  final Map<String, String> _cvEn;

  bool get isPt => locale == AppLocale.pt;

  // Header & Navigation
  String get contactCta => _l10n.contactCta;
  String get contactCaioCta => _l10n.contactCaioCta;
  String get backToHub => _l10n.backToHub;

  String get tabProfile => _l10n.tabProfile;
  String get tabQuests => _l10n.tabQuests;
  String get tabProjects => _l10n.tabProjects;
  String get tabSkills => _l10n.tabSkills;

  // Mobile V3 Portals
  String get portalProfile => _l10n.portalProfile;
  String get portalQuests => _l10n.portalQuests;
  String get portalProjects => _l10n.portalProjects;
  String get portalSkills => _l10n.portalSkills;

  // Profile panel
  String get availabilityBadge => _l10n.availabilityBadge;
  String get heroSubtitle => _l10n.heroSubtitle;
  String get playerStatsTitle => _l10n.playerStatsTitle;
  String get statYearsLabel => _l10n.statYearsLabel;
  String get statDownloadsLabel => _l10n.statDownloadsLabel;
  String get statClinicsLabel => _l10n.statClinicsLabel;
  String get statProfilesLabel => _l10n.statProfilesLabel;
  String get clinicsShortLabel => _l10n.clinicsShortLabel;
  String get softSkillsHeading => _l10n.softSkillsHeading;

  // Quests panel
  String get questLogTitle => _l10n.questLogTitle;
  String missionsCleared(int count) => _l10n.missionsCleared(count);

  // Projects panel
  String get inventoryTitle => _l10n.inventoryTitle;
  String equippedItems(int count) => _l10n.equippedItems(count);

  String projectActionLabel(String url, String title) {
    final lowerTitle = title.toLowerCase();
    if (lowerTitle.contains('anti-ux')) return _l10n.actionPlay;
    if (url.contains('github.com')) return 'GitHub';
    if (url.contains('vercel.app')) return _l10n.actionVisit;
    return _l10n.actionOpen;
  }

  // Skill Tree panel
  String get skillTreeTitle => _l10n.skillTreeTitle;
  String get techStackCardTitle => _l10n.techStackCardTitle;
  String get educationCardTitle => _l10n.educationCardTitle;
  String get languagesCardTitle => _l10n.languagesCardTitle;
  String get managementLabel => _l10n.managementLabel;
  String get toggleThemeTooltip => _l10n.toggleThemeTooltip;
  String get playerDossierTitle => _l10n.playerDossierTitle;
  String get quickLinksTitle => _l10n.quickLinksTitle;
  String get portfolioLinkLabel => _l10n.portfolioLinkLabel;
  String get phoneLinkLabel => _l10n.phoneLinkLabel;
  String get activeQuestLabel => _l10n.activeQuestLabel;
  String get questClearedLabel => _l10n.questClearedLabel;

  // New labels
  String get navInicio => _l10n.navInicio;
  String get navProjetos => _l10n.navProjetos;
  String get navServicos => _l10n.navServicos;
  String get localTimeLabel => _l10n.localTimeLabel;

  // Hero section labels
  String get heroCodeWord => _l10n.heroCodeWord;
  String get heroCreativeWord => _l10n.heroCreativeWord;
  String get heroViewProjects => _l10n.heroViewProjects;

  /// Returns [ptText] verbatim when [AppLocale.pt] is active (guaranteeing
  /// `assets/cv.md` fidelity), or a matching English rendering when [AppLocale.en]
  /// is selected.
  String translateCvText(String ptText) {
    if (isPt) return ptText;
    return _cvEn[ptText] ?? ptText;
  }
}
