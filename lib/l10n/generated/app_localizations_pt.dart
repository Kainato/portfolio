// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get contactCta => 'Contatar';

  @override
  String get contactCaioCta => 'Contatar Caio';

  @override
  String get backToHub => 'Voltar ao Hub';

  @override
  String get tabProfile => 'Perfil';

  @override
  String get tabQuests => 'Quests (Exp)';

  @override
  String get tabProjects => 'Projetos';

  @override
  String get tabSkills => 'Skill Tree';

  @override
  String get portalProfile => '1. Perfil & Contato';

  @override
  String get portalQuests => '2. Quest Log (Experiência)';

  @override
  String get portalProjects => '3. Inventory (Projetos)';

  @override
  String get portalSkills => '4. Skill Tree & Certs';

  @override
  String get availabilityBadge => 'DISPONÍVEL • REMOTO / HÍBRIDO';

  @override
  String get heroSubtitle =>
      'Desenvolvedor Flutter Sênior • Arquitetura & Liderança Técnica';

  @override
  String get playerStatsTitle => 'STATUS DO JOGADOR';

  @override
  String get statYearsLabel => 'Anos em Flutter';

  @override
  String get statDownloadsLabel => 'Downloads Play Store';

  @override
  String get statClinicsLabel => 'Unidades Clínicas';

  @override
  String get statProfilesLabel => 'Perfis no TeaTech';

  @override
  String get clinicsShortLabel => 'Clínicas';

  @override
  String get softSkillsHeading => 'TRAÇOS DE GUILDA — SOFT SKILLS';

  @override
  String get questLogTitle => 'QUEST LOG — EXPERIÊNCIA PROFISSIONAL';

  @override
  String missionsCleared(int count) {
    return '$count MISSIONS CLEARED';
  }

  @override
  String get inventoryTitle => 'INVENTORY — PROJETOS EM DESTAQUE';

  @override
  String equippedItems(int count) {
    return '$count EQUIPPED ITEMS';
  }

  @override
  String get actionPlay => 'Jogar';

  @override
  String get actionVisit => 'Visitar';

  @override
  String get actionOpen => 'Abrir';

  @override
  String get skillTreeTitle => 'SKILL TREE — STACK, FORMAÇÃO & IDIOMAS';

  @override
  String get techStackCardTitle => 'Stack Técnica';

  @override
  String get educationCardTitle => 'Formação & Certificações';

  @override
  String get languagesCardTitle => 'Idiomas & Gestão';

  @override
  String get managementLabel => 'Gestão';

  @override
  String get toggleThemeTooltip => 'Alternar tema';

  @override
  String get playerDossierTitle => 'PLAYER DOSSIER';

  @override
  String get quickLinksTitle => 'Links Rápidos';

  @override
  String get portfolioLinkLabel => 'Portfólio';

  @override
  String get phoneLinkLabel => 'Telefone';

  @override
  String get legalPrivacyLink => 'Política de Privacidade';

  @override
  String get legalTermsLink => 'Termos de Uso';

  @override
  String get legalLicensesLink => 'Licenças';

  @override
  String get linkOpenFailed =>
      'Não foi possível abrir o link neste dispositivo. Copie o endereço manualmente.';

  @override
  String get activeQuestLabel => 'ACTIVE QUEST';

  @override
  String get questClearedLabel => 'QUEST CLEARED';

  @override
  String get cvLoadError =>
      'Não foi possível carregar o currículo. Tente novamente.';

  @override
  String get navInicio => 'Início';

  @override
  String get navProjetos => 'Projetos';

  @override
  String get navServicos => 'Serviços';

  @override
  String get localTimeLabel => 'Hora local';

  @override
  String get heroCodeWord => 'Código';

  @override
  String get heroCreativeWord => 'Criativo.';

  @override
  String get heroViewProjects => 'Ver meus projetos';
}
