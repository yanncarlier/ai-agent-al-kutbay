import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_th.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('pt'),
    Locale('ru'),
    Locale('th'),
    Locale('uk'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Al-kutbay'**
  String get appTitle;

  /// No description provided for @proBadge.
  ///
  /// In en, this message translates to:
  /// **'PRO'**
  String get proBadge;

  /// No description provided for @geminiLiveActive.
  ///
  /// In en, this message translates to:
  /// **'LIVE ACTIVE'**
  String get geminiLiveActive;

  /// No description provided for @connecting.
  ///
  /// In en, this message translates to:
  /// **'CONNECTING...'**
  String get connecting;

  /// No description provided for @standbyMode.
  ///
  /// In en, this message translates to:
  /// **'STANDBY'**
  String get standbyMode;

  /// No description provided for @geminiIsWatching.
  ///
  /// In en, this message translates to:
  /// **'WATCHING'**
  String get geminiIsWatching;

  /// No description provided for @visionReady.
  ///
  /// In en, this message translates to:
  /// **'VISION READY'**
  String get visionReady;

  /// No description provided for @geminiLiveOn.
  ///
  /// In en, this message translates to:
  /// **'LIVE IS ON'**
  String get geminiLiveOn;

  /// No description provided for @sayHello.
  ///
  /// In en, this message translates to:
  /// **'Say hello to start talking'**
  String get sayHello;

  /// No description provided for @establishingConnection.
  ///
  /// In en, this message translates to:
  /// **'ESTABLISHING SECURE CONNECTION'**
  String get establishingConnection;

  /// No description provided for @connectingToGemini.
  ///
  /// In en, this message translates to:
  /// **'Connecting to Live API...'**
  String get connectingToGemini;

  /// No description provided for @tapToInitialize.
  ///
  /// In en, this message translates to:
  /// **'TAP TO INITIALIZE'**
  String get tapToInitialize;

  /// No description provided for @startRealtime.
  ///
  /// In en, this message translates to:
  /// **'Start your real-time live multimodal AI'**
  String get startRealtime;

  /// No description provided for @connectBtn.
  ///
  /// In en, this message translates to:
  /// **'CONNECT'**
  String get connectBtn;

  /// No description provided for @listenBtn.
  ///
  /// In en, this message translates to:
  /// **'LISTEN'**
  String get listenBtn;

  /// No description provided for @talkBtn.
  ///
  /// In en, this message translates to:
  /// **'TALK'**
  String get talkBtn;

  /// No description provided for @frontBtn.
  ///
  /// In en, this message translates to:
  /// **'FRONT'**
  String get frontBtn;

  /// No description provided for @backBtn.
  ///
  /// In en, this message translates to:
  /// **'BACK'**
  String get backBtn;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// No description provided for @play.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get play;

  /// No description provided for @deleteVoiceLog.
  ///
  /// In en, this message translates to:
  /// **'Delete voice log?'**
  String get deleteVoiceLog;

  /// No description provided for @voiceLogDeleted.
  ///
  /// In en, this message translates to:
  /// **'Voice log deleted'**
  String get voiceLogDeleted;

  /// No description provided for @couldNotDeleteVoiceLog.
  ///
  /// In en, this message translates to:
  /// **'Could not delete voice log'**
  String get couldNotDeleteVoiceLog;

  /// No description provided for @userVoice.
  ///
  /// In en, this message translates to:
  /// **'User voice'**
  String get userVoice;

  /// No description provided for @agentVoice.
  ///
  /// In en, this message translates to:
  /// **'Agent voice'**
  String get agentVoice;

  /// No description provided for @voiceRecording.
  ///
  /// In en, this message translates to:
  /// **'Voice recording'**
  String get voiceRecording;

  /// No description provided for @connections.
  ///
  /// In en, this message translates to:
  /// **'Connections'**
  String get connections;

  /// No description provided for @getFreeApiKey.
  ///
  /// In en, this message translates to:
  /// **'Get a Free Gemini API Key'**
  String get getFreeApiKey;

  /// No description provided for @apiKey.
  ///
  /// In en, this message translates to:
  /// **'API Key'**
  String get apiKey;

  /// No description provided for @saveApiKey.
  ///
  /// In en, this message translates to:
  /// **'Save API Key'**
  String get saveApiKey;

  /// No description provided for @apiKeySaved.
  ///
  /// In en, this message translates to:
  /// **'API Key saved successfully'**
  String get apiKeySaved;

  /// No description provided for @apiEndpoint.
  ///
  /// In en, this message translates to:
  /// **'API Endpoint'**
  String get apiEndpoint;

  /// No description provided for @endpointUrl.
  ///
  /// In en, this message translates to:
  /// **'Endpoint URL'**
  String get endpointUrl;

  /// No description provided for @loadModules.
  ///
  /// In en, this message translates to:
  /// **'Load modules'**
  String get loadModules;

  /// No description provided for @modulesLoaded.
  ///
  /// In en, this message translates to:
  /// **'Modules loaded from endpoint.'**
  String get modulesLoaded;

  /// No description provided for @availableModules.
  ///
  /// In en, this message translates to:
  /// **'Available Modules'**
  String get availableModules;

  /// No description provided for @selectModule.
  ///
  /// In en, this message translates to:
  /// **'Select module'**
  String get selectModule;

  /// No description provided for @subscription.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get subscription;

  /// No description provided for @subscriptionStatus.
  ///
  /// In en, this message translates to:
  /// **'Subscription Status'**
  String get subscriptionStatus;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @inactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get inactive;

  /// No description provided for @restorePurchase.
  ///
  /// In en, this message translates to:
  /// **'Restore Purchase'**
  String get restorePurchase;

  /// No description provided for @manageSubscription.
  ///
  /// In en, this message translates to:
  /// **'Manage Subscription'**
  String get manageSubscription;

  /// No description provided for @subscriptionRefreshed.
  ///
  /// In en, this message translates to:
  /// **'Subscription status refreshed.'**
  String get subscriptionRefreshed;

  /// No description provided for @purchaseRestored.
  ///
  /// In en, this message translates to:
  /// **'Purchase restored successfully.'**
  String get purchaseRestored;

  /// No description provided for @noPurchaseFound.
  ///
  /// In en, this message translates to:
  /// **'No active purchase found.'**
  String get noPurchaseFound;

  /// No description provided for @unableToOpenBrowser.
  ///
  /// In en, this message translates to:
  /// **'Unable to open browser for the selected link.'**
  String get unableToOpenBrowser;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get support;

  /// No description provided for @sendFeedback.
  ///
  /// In en, this message translates to:
  /// **'Send Feedback'**
  String get sendFeedback;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @termsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfService;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select language'**
  String get selectLanguage;

  /// No description provided for @view.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @streamingMetrics.
  ///
  /// In en, this message translates to:
  /// **'Streaming Metrics'**
  String get streamingMetrics;

  /// No description provided for @languageAndSupport.
  ///
  /// In en, this message translates to:
  /// **'Language & Support'**
  String get languageAndSupport;

  /// No description provided for @saveAllSettings.
  ///
  /// In en, this message translates to:
  /// **'Save All Settings'**
  String get saveAllSettings;

  /// No description provided for @allSettingsSaved.
  ///
  /// In en, this message translates to:
  /// **'All connection settings saved!'**
  String get allSettingsSaved;

  /// No description provided for @micChunkAccumulation.
  ///
  /// In en, this message translates to:
  /// **'Mic Chunk Accumulation'**
  String get micChunkAccumulation;

  /// No description provided for @immediateLowestLatency.
  ///
  /// In en, this message translates to:
  /// **'Immediate (lowest latency)'**
  String get immediateLowestLatency;

  /// No description provided for @nxBatch.
  ///
  /// In en, this message translates to:
  /// **'{n}× batch'**
  String nxBatch(int n);

  /// No description provided for @hintInstantSend.
  ///
  /// In en, this message translates to:
  /// **'1 = instant send'**
  String get hintInstantSend;

  /// No description provided for @hintMaxBatch.
  ///
  /// In en, this message translates to:
  /// **'8 = max batch'**
  String get hintMaxBatch;

  /// No description provided for @sendAudioOnlyWhenSoundDetected.
  ///
  /// In en, this message translates to:
  /// **'Send audio only when sound detected'**
  String get sendAudioOnlyWhenSoundDetected;

  /// No description provided for @savesBandwidth.
  ///
  /// In en, this message translates to:
  /// **'Saves bandwidth.'**
  String get savesBandwidth;

  /// No description provided for @soundDetection.
  ///
  /// In en, this message translates to:
  /// **'Sound Detection'**
  String get soundDetection;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'ar',
        'de',
        'en',
        'es',
        'fr',
        'hi',
        'it',
        'ja',
        'ko',
        'pt',
        'ru',
        'th',
        'uk',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hans':
            return AppLocalizationsZhHans();
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'th':
      return AppLocalizationsTh();
    case 'uk':
      return AppLocalizationsUk();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
