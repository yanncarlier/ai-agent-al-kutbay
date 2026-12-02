// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Al-kutbay';

  @override
  String get proBadge => 'PRO';

  @override
  String get geminiLiveActive => 'LIVE ACTIVE';

  @override
  String get connecting => 'CONNECTING...';

  @override
  String get standbyMode => 'STANDBY';

  @override
  String get geminiIsWatching => 'WATCHING';

  @override
  String get visionReady => 'VISION READY';

  @override
  String get geminiLiveOn => 'LIVE IS ON';

  @override
  String get sayHello => 'Say hello to start talking';

  @override
  String get establishingConnection => 'ESTABLISHING SECURE CONNECTION';

  @override
  String get connectingToGemini => 'Connecting to Live API...';

  @override
  String get tapToInitialize => 'TAP TO INITIALIZE';

  @override
  String get startRealtime => 'Start your real-time live multimodal AI';

  @override
  String get connectBtn => 'CONNECT';

  @override
  String get listenBtn => 'LISTEN';

  @override
  String get talkBtn => 'TALK';

  @override
  String get frontBtn => 'FRONT';

  @override
  String get backBtn => 'BACK';

  @override
  String get settings => 'Settings';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get back => 'Back';

  @override
  String get refresh => 'Refresh';

  @override
  String get delete => 'Delete';

  @override
  String get stop => 'Stop';

  @override
  String get play => 'Play';

  @override
  String get deleteVoiceLog => 'Delete voice log?';

  @override
  String get voiceLogDeleted => 'Voice log deleted';

  @override
  String get couldNotDeleteVoiceLog => 'Could not delete voice log';

  @override
  String get userVoice => 'User voice';

  @override
  String get agentVoice => 'Agent voice';

  @override
  String get voiceRecording => 'Voice recording';

  @override
  String get connections => 'Connections';

  @override
  String get getFreeApiKey => 'Get a Free Gemini API Key';

  @override
  String get apiKey => 'API Key';

  @override
  String get saveApiKey => 'Save API Key';

  @override
  String get apiKeySaved => 'API Key saved successfully';

  @override
  String get apiEndpoint => 'API Endpoint';

  @override
  String get endpointUrl => 'Endpoint URL';

  @override
  String get loadModules => 'Load modules';

  @override
  String get modulesLoaded => 'Modules loaded from endpoint.';

  @override
  String get availableModules => 'Available Modules';

  @override
  String get selectModule => 'Select module';

  @override
  String get subscription => 'Subscription';

  @override
  String get subscriptionStatus => 'Subscription Status';

  @override
  String get active => 'Active';

  @override
  String get inactive => 'Inactive';

  @override
  String get restorePurchase => 'Restore Purchase';

  @override
  String get manageSubscription => 'Manage Subscription';

  @override
  String get subscriptionRefreshed => 'Subscription status refreshed.';

  @override
  String get purchaseRestored => 'Purchase restored successfully.';

  @override
  String get noPurchaseFound => 'No active purchase found.';

  @override
  String get unableToOpenBrowser =>
      'Unable to open browser for the selected link.';

  @override
  String get support => 'Support';

  @override
  String get sendFeedback => 'Send Feedback';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get language => 'Language';

  @override
  String get selectLanguage => 'Select language';

  @override
  String get view => 'View';

  @override
  String get close => 'Close';

  @override
  String get streamingMetrics => 'Streaming Metrics';

  @override
  String get languageAndSupport => 'Language & Support';

  @override
  String get saveAllSettings => 'Save All Settings';

  @override
  String get allSettingsSaved => 'All connection settings saved!';

  @override
  String get micChunkAccumulation => 'Mic Chunk Accumulation';

  @override
  String get immediateLowestLatency => 'Immediate (lowest latency)';

  @override
  String nxBatch(int n) {
    return '$n× batch';
  }

  @override
  String get hintInstantSend => '1 = instant send';

  @override
  String get hintMaxBatch => '8 = max batch';

  @override
  String get sendAudioOnlyWhenSoundDetected =>
      'Send audio only when sound detected';

  @override
  String get savesBandwidth => 'Saves bandwidth.';

  @override
  String get soundDetection => 'Sound Detection';
}
