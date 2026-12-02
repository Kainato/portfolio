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

  /// No description provided for @appTitle.
  ///
  /// In pt, this message translates to:
  /// **'Portfólio de Caio Kainato Calado'**
  String get appTitle;

  /// No description provided for @homeTitle.
  ///
  /// In pt, this message translates to:
  /// **'Início'**
  String get homeTitle;

  /// No description provided for @titaTitle.
  ///
  /// In pt, this message translates to:
  /// **'Tita Therapy'**
  String get titaTitle;

  /// No description provided for @mundosTitle.
  ///
  /// In pt, this message translates to:
  /// **'Mundos'**
  String get mundosTitle;

  /// No description provided for @experienceTitle.
  ///
  /// In pt, this message translates to:
  /// **'Experiência'**
  String get experienceTitle;

  /// No description provided for @notFoundTitle.
  ///
  /// In pt, this message translates to:
  /// **'Página não encontrada'**
  String get notFoundTitle;

  /// No description provided for @notFoundMessage.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível encontrar esta página.'**
  String get notFoundMessage;

  /// No description provided for @goHome.
  ///
  /// In pt, this message translates to:
  /// **'Voltar ao início'**
  String get goHome;

  /// No description provided for @switchLanguage.
  ///
  /// In pt, this message translates to:
  /// **'Mudar idioma'**
  String get switchLanguage;

  /// No description provided for @currentLanguage.
  ///
  /// In pt, this message translates to:
  /// **'Português'**
  String get currentLanguage;

  /// No description provided for @componentShowcaseTitle.
  ///
  /// In pt, this message translates to:
  /// **'Laboratório de componentes'**
  String get componentShowcaseTitle;

  /// No description provided for @componentShowcaseIntro.
  ///
  /// In pt, this message translates to:
  /// **'Uma prévia dos componentes reutilizáveis e dos tokens visuais do portfólio.'**
  String get componentShowcaseIntro;

  /// No description provided for @componentNavProjects.
  ///
  /// In pt, this message translates to:
  /// **'Projetos'**
  String get componentNavProjects;

  /// No description provided for @componentNavLab.
  ///
  /// In pt, this message translates to:
  /// **'Componentes'**
  String get componentNavLab;

  /// No description provided for @componentMenu.
  ///
  /// In pt, this message translates to:
  /// **'Abrir navegação'**
  String get componentMenu;

  /// No description provided for @componentNavigation.
  ///
  /// In pt, this message translates to:
  /// **'Barra superior'**
  String get componentNavigation;

  /// No description provided for @componentTokens.
  ///
  /// In pt, this message translates to:
  /// **'Tokens visuais'**
  String get componentTokens;

  /// No description provided for @componentMetrics.
  ///
  /// In pt, this message translates to:
  /// **'Cards de métricas'**
  String get componentMetrics;

  /// No description provided for @componentActions.
  ///
  /// In pt, this message translates to:
  /// **'Botões e chips'**
  String get componentActions;

  /// No description provided for @componentProjects.
  ///
  /// In pt, this message translates to:
  /// **'Card de projeto'**
  String get componentProjects;

  /// No description provided for @componentDevices.
  ///
  /// In pt, this message translates to:
  /// **'Molduras de dispositivo'**
  String get componentDevices;

  /// No description provided for @componentCode.
  ///
  /// In pt, this message translates to:
  /// **'Janela de código'**
  String get componentCode;

  /// No description provided for @componentTimeline.
  ///
  /// In pt, this message translates to:
  /// **'Linha do tempo'**
  String get componentTimeline;

  /// No description provided for @componentFooter.
  ///
  /// In pt, this message translates to:
  /// **'Rodapé'**
  String get componentFooter;

  /// No description provided for @componentPrimaryAction.
  ///
  /// In pt, this message translates to:
  /// **'Abrir projeto'**
  String get componentPrimaryAction;

  /// No description provided for @componentSecondaryAction.
  ///
  /// In pt, this message translates to:
  /// **'Ver experiência'**
  String get componentSecondaryAction;

  /// No description provided for @componentCategory.
  ///
  /// In pt, this message translates to:
  /// **'plataforma de saúde'**
  String get componentCategory;

  /// No description provided for @componentProjectTitle.
  ///
  /// In pt, this message translates to:
  /// **'Ecossistema TeaTech'**
  String get componentProjectTitle;

  /// No description provided for @componentProjectDescription.
  ///
  /// In pt, this message translates to:
  /// **'A implantação unificou 3 sistemas legados e substituiu processos em papel em 9 unidades.'**
  String get componentProjectDescription;

  /// No description provided for @componentMetricYears.
  ///
  /// In pt, this message translates to:
  /// **'anos de experiência com Flutter'**
  String get componentMetricYears;

  /// No description provided for @componentMetricDownloads.
  ///
  /// In pt, this message translates to:
  /// **'downloads na Google Play'**
  String get componentMetricDownloads;

  /// No description provided for @componentMetricLocations.
  ///
  /// In pt, this message translates to:
  /// **'unidades clínicas'**
  String get componentMetricLocations;

  /// No description provided for @componentMetricReports.
  ///
  /// In pt, this message translates to:
  /// **'geração de relatórios'**
  String get componentMetricReports;

  /// No description provided for @componentMetricSystems.
  ///
  /// In pt, this message translates to:
  /// **'sistemas legados unificados'**
  String get componentMetricSystems;

  /// No description provided for @componentMetricProfiles.
  ///
  /// In pt, this message translates to:
  /// **'perfis ativos'**
  String get componentMetricProfiles;

  /// No description provided for @componentProjectAction.
  ///
  /// In pt, this message translates to:
  /// **'Ler estudo de caso'**
  String get componentProjectAction;

  /// No description provided for @componentBrowserAddress.
  ///
  /// In pt, this message translates to:
  /// **'kainato.github.io/portfolio'**
  String get componentBrowserAddress;

  /// No description provided for @componentPreviewHeading.
  ///
  /// In pt, this message translates to:
  /// **'Atividade clínica'**
  String get componentPreviewHeading;

  /// No description provided for @componentPreviewBody.
  ///
  /// In pt, this message translates to:
  /// **'Interface de acompanhamento multiplataforma'**
  String get componentPreviewBody;

  /// No description provided for @componentPhoneHeading.
  ///
  /// In pt, this message translates to:
  /// **'Mundos Mobile'**
  String get componentPhoneHeading;

  /// No description provided for @componentPhoneBody.
  ///
  /// In pt, this message translates to:
  /// **'Evoluções terapêuticas'**
  String get componentPhoneBody;

  /// No description provided for @componentRoleTitle.
  ///
  /// In pt, this message translates to:
  /// **'Desenvolvedor Flutter'**
  String get componentRoleTitle;

  /// No description provided for @componentRoleCompany.
  ///
  /// In pt, this message translates to:
  /// **'Projetos independentes'**
  String get componentRoleCompany;

  /// No description provided for @componentRolePeriod.
  ///
  /// In pt, this message translates to:
  /// **'06/2026 – atual'**
  String get componentRolePeriod;

  /// No description provided for @componentRoleDescription.
  ///
  /// In pt, this message translates to:
  /// **'Desenvolvi um jogo em Flutter com 12 fases, estruturado em Clean Architecture por feature e publicado na Web.'**
  String get componentRoleDescription;

  /// No description provided for @componentCopyright.
  ///
  /// In pt, this message translates to:
  /// **'© Caio Calado de Araújo'**
  String get componentCopyright;

  /// No description provided for @componentBuiltWith.
  ///
  /// In pt, this message translates to:
  /// **'Feito com Flutter Web'**
  String get componentBuiltWith;

  /// No description provided for @componentGitHub.
  ///
  /// In pt, this message translates to:
  /// **'GitHub'**
  String get componentGitHub;

  /// No description provided for @componentLinkedIn.
  ///
  /// In pt, this message translates to:
  /// **'LinkedIn'**
  String get componentLinkedIn;

  /// No description provided for @componentTokenBackground.
  ///
  /// In pt, this message translates to:
  /// **'Fundo'**
  String get componentTokenBackground;

  /// No description provided for @componentTokenSurface.
  ///
  /// In pt, this message translates to:
  /// **'Superfície'**
  String get componentTokenSurface;

  /// No description provided for @componentTokenElevated.
  ///
  /// In pt, this message translates to:
  /// **'Elevada'**
  String get componentTokenElevated;

  /// No description provided for @componentTokenBorder.
  ///
  /// In pt, this message translates to:
  /// **'Borda'**
  String get componentTokenBorder;

  /// No description provided for @componentTokenPrimary.
  ///
  /// In pt, this message translates to:
  /// **'Primária'**
  String get componentTokenPrimary;

  /// No description provided for @componentTokenStatus.
  ///
  /// In pt, this message translates to:
  /// **'Status'**
  String get componentTokenStatus;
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
