// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get geminiLiveActive => 'LIVE ACTIVE';

  @override
  String get connecting => 'कनेक्ट हो रहा है...';

  @override
  String get standbyMode => 'STANDBY';

  @override
  String get geminiLiveOn => 'LIVE चालू है';

  @override
  String get sayHello => 'बात शुरू करने के लिए हैलो बोलें';

  @override
  String get establishingConnection => 'सुरक्षित कनेक्शन स्थापित हो रहा है';

  @override
  String get connectingToGemini => 'Live API से कनेक्ट हो रहा है...';

  @override
  String get tapToInitialize => 'शुरू करने के लिए टैप करें';

  @override
  String get startRealtime => 'अपना रीयल-टाइम मल्टीमोडल AI शुरू करें';

  @override
  String get connectBtn => 'कनेक्ट';

  @override
  String get listenBtn => 'सुनें';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get save => 'सहेजें';

  @override
  String get stop => 'रोकें';

  @override
  String get connections => 'कनेक्शन';

  @override
  String get getFreeApiKey => 'मुफ़्त Gemini API कुंजी प्राप्त करें';

  @override
  String get apiKey => 'API कुंजी';

  @override
  String get saveApiKey => 'API कुंजी सहेजें';

  @override
  String get apiKeySaved => 'API कुंजी सफलतापूर्वक सहेजी गई';

  @override
  String get apiEndpoint => 'API एंडपॉइंट';

  @override
  String get endpointUrl => 'एंडपॉइंट URL';

  @override
  String get availableModules => 'उपलब्ध मॉड्यूल';

  @override
  String get selectModule => 'मॉड्यूल चुनें';

  @override
  String get unableToOpenBrowser =>
      'चयनित लिंक के लिए ब्राउज़र नहीं खोला जा सका।';

  @override
  String get support => 'सहायता';

  @override
  String get sendFeedback => 'फ़ीडबैक भेजें';

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get termsOfService => 'सेवा की शर्तें';

  @override
  String get language => 'भाषा';

  @override
  String get selectLanguage => 'भाषा चुनें';

  @override
  String get close => 'बंद करें';

  @override
  String get streamingMetrics => 'स्ट्रीमिंग मेट्रिक्स';

  @override
  String get languageAndSupport => 'भाषा और सहायता';

  @override
  String get saveAllSettings => 'सभी सेटिंग्स सहेजें';

  @override
  String get allSettingsSaved => 'सभी कनेक्शन सेटिंग्स सहेजी गईं!';

  @override
  String get micChunkAccumulation => 'माइक चंक संचय';

  @override
  String get immediateLowestLatency => 'तुरंत (न्यूनतम लेटेंसी)';

  @override
  String nxBatch(int n) {
    return '$n× बैच';
  }

  @override
  String get hintInstantSend => '1 = तुरंत भेजें';

  @override
  String get hintMaxBatch => '8 = अधिकतम बैच';

  @override
  String get sendAudioOnlyWhenSoundDetected =>
      'केवल ध्वनि पहचाने जाने पर ऑडियो भेजें';

  @override
  String get savesBandwidth => 'बैंडविड्थ बचाता है।';

  @override
  String get silenceHoldTime => 'साइलेंस होल्ड समय';

  @override
  String get streamAfterSilenceHint =>
      'ध्वनि रुकने के बाद स्ट्रीमिंग जारी रखने के सेकंड';

  @override
  String get soundDetection => 'ध्वनि पहचान';
}
