import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('pt'),
  ];

  /// No description provided for @contactCta.
  ///
  /// In pt, this message translates to:
  /// **'Contatar'**
  String get contactCta;

  /// No description provided for @contactCaioCta.
  ///
  /// In pt, this message translates to:
  /// **'Contatar Caio'**
  String get contactCaioCta;

  /// No description provided for @backToHub.
  ///
  /// In pt, this message translates to:
  /// **'Voltar ao Hub'**
  String get backToHub;

  /// No description provided for @tabProfile.
  ///
  /// In pt, this message translates to:
  /// **'Perfil'**
  String get tabProfile;

  /// No description provided for @tabQuests.
  ///
  /// In pt, this message translates to:
  /// **'Quests (Exp)'**
  String get tabQuests;

  /// No description provided for @tabProjects.
  ///
  /// In pt, this message translates to:
  /// **'Projetos'**
  String get tabProjects;

  /// No description provided for @tabSkills.
  ///
  /// In pt, this message translates to:
  /// **'Skill Tree'**
  String get tabSkills;

  /// No description provided for @portalProfile.
  ///
  /// In pt, this message translates to:
  /// **'1. Perfil & Contato'**
  String get portalProfile;

  /// No description provided for @portalQuests.
  ///
  /// In pt, this message translates to:
  /// **'2. Quest Log (Experiência)'**
  String get portalQuests;

  /// No description provided for @portalProjects.
  ///
  /// In pt, this message translates to:
  /// **'3. Inventory (Projetos)'**
  String get portalProjects;

  /// No description provided for @portalSkills.
  ///
  /// In pt, this message translates to:
  /// **'4. Skill Tree & Certs'**
  String get portalSkills;

  /// No description provided for @availabilityBadge.
  ///
  /// In pt, this message translates to:
  /// **'DISPONÍVEL • REMOTO / HÍBRIDO'**
  String get availabilityBadge;

  /// No description provided for @heroSubtitle.
  ///
  /// In pt, this message translates to:
  /// **'Desenvolvedor Flutter Sênior • Arquitetura & Liderança Técnica'**
  String get heroSubtitle;

  /// No description provided for @playerStatsTitle.
  ///
  /// In pt, this message translates to:
  /// **'STATUS DO JOGADOR'**
  String get playerStatsTitle;

  /// No description provided for @statYearsLabel.
  ///
  /// In pt, this message translates to:
  /// **'Anos em Flutter'**
  String get statYearsLabel;

  /// No description provided for @statDownloadsLabel.
  ///
  /// In pt, this message translates to:
  /// **'Downloads Play Store'**
  String get statDownloadsLabel;

  /// No description provided for @statClinicsLabel.
  ///
  /// In pt, this message translates to:
  /// **'Unidades Clínicas'**
  String get statClinicsLabel;

  /// No description provided for @statProfilesLabel.
  ///
  /// In pt, this message translates to:
  /// **'Perfis no TeaTech'**
  String get statProfilesLabel;

  /// No description provided for @clinicsShortLabel.
  ///
  /// In pt, this message translates to:
  /// **'Clínicas'**
  String get clinicsShortLabel;

  /// No description provided for @softSkillsHeading.
  ///
  /// In pt, this message translates to:
  /// **'TRAÇOS DE GUILDA — SOFT SKILLS'**
  String get softSkillsHeading;

  /// No description provided for @questLogTitle.
  ///
  /// In pt, this message translates to:
  /// **'QUEST LOG — EXPERIÊNCIA PROFISSIONAL'**
  String get questLogTitle;

  /// No description provided for @missionsCleared.
  ///
  /// In pt, this message translates to:
  /// **'{count} MISSIONS CLEARED'**
  String missionsCleared(int count);

  /// No description provided for @inventoryTitle.
  ///
  /// In pt, this message translates to:
  /// **'INVENTORY — PROJETOS EM DESTAQUE'**
  String get inventoryTitle;

  /// No description provided for @equippedItems.
  ///
  /// In pt, this message translates to:
  /// **'{count} EQUIPPED ITEMS'**
  String equippedItems(int count);

  /// No description provided for @actionPlay.
  ///
  /// In pt, this message translates to:
  /// **'Jogar'**
  String get actionPlay;

  /// No description provided for @actionVisit.
  ///
  /// In pt, this message translates to:
  /// **'Visitar'**
  String get actionVisit;

  /// No description provided for @actionOpen.
  ///
  /// In pt, this message translates to:
  /// **'Abrir'**
  String get actionOpen;

  /// No description provided for @skillTreeTitle.
  ///
  /// In pt, this message translates to:
  /// **'SKILL TREE — STACK, FORMAÇÃO & IDIOMAS'**
  String get skillTreeTitle;

  /// No description provided for @techStackCardTitle.
  ///
  /// In pt, this message translates to:
  /// **'Stack Técnica'**
  String get techStackCardTitle;

  /// No description provided for @educationCardTitle.
  ///
  /// In pt, this message translates to:
  /// **'Formação & Certificações'**
  String get educationCardTitle;

  /// No description provided for @languagesCardTitle.
  ///
  /// In pt, this message translates to:
  /// **'Idiomas & Gestão'**
  String get languagesCardTitle;

  /// No description provided for @managementLabel.
  ///
  /// In pt, this message translates to:
  /// **'Gestão'**
  String get managementLabel;

  /// No description provided for @toggleThemeTooltip.
  ///
  /// In pt, this message translates to:
  /// **'Alternar tema'**
  String get toggleThemeTooltip;

  /// No description provided for @playerDossierTitle.
  ///
  /// In pt, this message translates to:
  /// **'PLAYER DOSSIER'**
  String get playerDossierTitle;

  /// No description provided for @quickLinksTitle.
  ///
  /// In pt, this message translates to:
  /// **'Links Rápidos'**
  String get quickLinksTitle;

  /// No description provided for @portfolioLinkLabel.
  ///
  /// In pt, this message translates to:
  /// **'Portfólio'**
  String get portfolioLinkLabel;

  /// No description provided for @phoneLinkLabel.
  ///
  /// In pt, this message translates to:
  /// **'Telefone'**
  String get phoneLinkLabel;

  /// No description provided for @legalPrivacyLink.
  ///
  /// In pt, this message translates to:
  /// **'Política de Privacidade'**
  String get legalPrivacyLink;

  /// No description provided for @legalTermsLink.
  ///
  /// In pt, this message translates to:
  /// **'Termos de Uso'**
  String get legalTermsLink;

  /// No description provided for @legalLicensesLink.
  ///
  /// In pt, this message translates to:
  /// **'Licenças'**
  String get legalLicensesLink;

  /// No description provided for @linkOpenFailed.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível abrir o link neste dispositivo. Copie o endereço manualmente.'**
  String get linkOpenFailed;

  /// No description provided for @activeQuestLabel.
  ///
  /// In pt, this message translates to:
  /// **'ACTIVE QUEST'**
  String get activeQuestLabel;

  /// No description provided for @questClearedLabel.
  ///
  /// In pt, this message translates to:
  /// **'QUEST CLEARED'**
  String get questClearedLabel;

  /// No description provided for @cvLoadError.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível carregar o currículo. Tente novamente.'**
  String get cvLoadError;

  /// No description provided for @navInicio.
  ///
  /// In pt, this message translates to:
  /// **'Início'**
  String get navInicio;

  /// No description provided for @navProjetos.
  ///
  /// In pt, this message translates to:
  /// **'Projetos'**
  String get navProjetos;

  /// No description provided for @navServicos.
  ///
  /// In pt, this message translates to:
  /// **'Serviços'**
  String get navServicos;

  /// No description provided for @localTimeLabel.
  ///
  /// In pt, this message translates to:
  /// **'Hora local'**
  String get localTimeLabel;

  /// No description provided for @heroCodeWord.
  ///
  /// In pt, this message translates to:
  /// **'Código'**
  String get heroCodeWord;

  /// No description provided for @heroCreativeWord.
  ///
  /// In pt, this message translates to:
  /// **'Criativo.'**
  String get heroCreativeWord;

  /// No description provided for @heroViewProjects.
  ///
  /// In pt, this message translates to:
  /// **'Ver meus projetos'**
  String get heroViewProjects;

  /// No description provided for @servicesDesignCategory.
  ///
  /// In pt, this message translates to:
  /// **'Design e direção de arte'**
  String get servicesDesignCategory;

  /// No description provided for @servicesDevelopmentCategory.
  ///
  /// In pt, this message translates to:
  /// **'Desenvolvimento criativo'**
  String get servicesDevelopmentCategory;

  /// No description provided for @servicesInitialPrompt.
  ///
  /// In pt, this message translates to:
  /// **'Selecione um serviço para ver os detalhes.'**
  String get servicesInitialPrompt;

  /// No description provided for @servicesWebsiteDesign.
  ///
  /// In pt, this message translates to:
  /// **'Design de sites'**
  String get servicesWebsiteDesign;

  /// No description provided for @servicesWebsiteDesignDescription.
  ///
  /// In pt, this message translates to:
  /// **'Direção visual e estrutura de páginas para experiências digitais claras e coerentes.'**
  String get servicesWebsiteDesignDescription;

  /// No description provided for @servicesInterfaces.
  ///
  /// In pt, this message translates to:
  /// **'Interfaces'**
  String get servicesInterfaces;

  /// No description provided for @servicesInterfacesDescription.
  ///
  /// In pt, this message translates to:
  /// **'Protótipos e componentes de interface com hierarquia, estados e acessibilidade em foco.'**
  String get servicesInterfacesDescription;

  /// No description provided for @services3dScenes.
  ///
  /// In pt, this message translates to:
  /// **'Cenas 3D'**
  String get services3dScenes;

  /// No description provided for @services3dScenesDescription.
  ///
  /// In pt, this message translates to:
  /// **'Estudos visuais com geometria, luz e materiais para composições digitais controladas.'**
  String get services3dScenesDescription;

  /// No description provided for @servicesPrototypes.
  ///
  /// In pt, this message translates to:
  /// **'Protótipos'**
  String get servicesPrototypes;

  /// No description provided for @servicesPrototypesDescription.
  ///
  /// In pt, this message translates to:
  /// **'Protótipos navegáveis para validar fluxo, conteúdo e comportamento antes da implementação.'**
  String get servicesPrototypesDescription;

  /// No description provided for @servicesInteractiveSites.
  ///
  /// In pt, this message translates to:
  /// **'Sites interativos'**
  String get servicesInteractiveSites;

  /// No description provided for @servicesInteractiveSitesDescription.
  ///
  /// In pt, this message translates to:
  /// **'Experiências responsivas com interação previsível para desktop, celular e teclado.'**
  String get servicesInteractiveSitesDescription;

  /// No description provided for @servicesShaders.
  ///
  /// In pt, this message translates to:
  /// **'Shaders WebGL'**
  String get servicesShaders;

  /// No description provided for @servicesShadersDescription.
  ///
  /// In pt, this message translates to:
  /// **'Experiências gráficas em tempo real desenvolvidas com atenção a desempenho e suporte do dispositivo.'**
  String get servicesShadersDescription;

  /// No description provided for @servicesAnimation.
  ///
  /// In pt, this message translates to:
  /// **'Animação'**
  String get servicesAnimation;

  /// No description provided for @servicesAnimationDescription.
  ///
  /// In pt, this message translates to:
  /// **'Movimento discreto para orientar a leitura e indicar estados, respeitando redução de movimento.'**
  String get servicesAnimationDescription;

  /// No description provided for @servicesContentIntegration.
  ///
  /// In pt, this message translates to:
  /// **'Integração de conteúdo'**
  String get servicesContentIntegration;

  /// No description provided for @servicesContentIntegrationDescription.
  ///
  /// In pt, this message translates to:
  /// **'Estruturação e integração de conteúdo existente em interfaces editáveis ou estáticas.'**
  String get servicesContentIntegrationDescription;

  /// No description provided for @servicesOptimization.
  ///
  /// In pt, this message translates to:
  /// **'Otimização'**
  String get servicesOptimization;

  /// No description provided for @servicesOptimizationDescription.
  ///
  /// In pt, this message translates to:
  /// **'Revisão de carregamento, layout e código para melhorar estabilidade e eficiência em diferentes telas.'**
  String get servicesOptimizationDescription;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
