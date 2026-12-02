// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get geminiLiveActive => 'LIVE АКТИВНО';

  @override
  String get connecting => 'ПІДКЛЮЧЕННЯ...';

  @override
  String get standbyMode => 'ОЧІКУВАННЯ';

  @override
  String get geminiLiveOn => 'LIVE УВІМКНЕНО';

  @override
  String get sayHello => 'Скажіть привіт, щоб почати розмову';

  @override
  String get establishingConnection => 'ВСТАНОВЛЕННЯ БЕЗПЕЧНОГО З\'ЄДНАННЯ';

  @override
  String get connectingToGemini => 'Підключення до Live API...';

  @override
  String get tapToInitialize => 'НАТИСНІТЬ ДЛЯ ІНІЦІАЛІЗАЦІЇ';

  @override
  String get startRealtime =>
      'Запустіть свій мультимодальний ШІ в реальному часі';

  @override
  String get connectBtn => 'ПІДКЛЮЧИТИ';

  @override
  String get listenBtn => 'СЛУХАТИ';

  @override
  String get settings => 'Налаштування';

  @override
  String get save => 'Зберегти';

  @override
  String get stop => 'Зупинити';

  @override
  String get connections => 'З\'єднання';

  @override
  String get getFreeApiKey => 'Отримати безкоштовний ключ Gemini API';

  @override
  String get apiKey => 'Ключ API';

  @override
  String get saveApiKey => 'Зберегти API-ключ';

  @override
  String get apiKeySaved => 'API-ключ успішно збережено';

  @override
  String get apiEndpoint => 'Кінцева точка API';

  @override
  String get endpointUrl => 'URL кінцевої точки';

  @override
  String get availableModules => 'Доступні модулі';

  @override
  String get selectModule => 'Вибрати модуль';

  @override
  String get unableToOpenBrowser =>
      'Не вдалося відкрити браузер для вибраного посилання.';

  @override
  String get support => 'Підтримка';

  @override
  String get sendFeedback => 'Надіслати відгук';

  @override
  String get privacyPolicy => 'Політика конфіденційності';

  @override
  String get termsOfService => 'Умови використання';

  @override
  String get language => 'Мова';

  @override
  String get selectLanguage => 'Вибрати мову';

  @override
  String get close => 'Закрити';

  @override
  String get streamingMetrics => 'Метрики потокової передачі';

  @override
  String get languageAndSupport => 'Мова та підтримка';

  @override
  String get saveAllSettings => 'Зберегти всі налаштування';

  @override
  String get allSettingsSaved => 'Усі налаштування підключення збережено!';

  @override
  String get micChunkAccumulation => 'Накопичення фрагментів мікрофона';

  @override
  String get immediateLowestLatency => 'Негайно (мінімальна затримка)';

  @override
  String nxBatch(int n) {
    return 'Пакет $n×';
  }

  @override
  String get hintInstantSend => '1 = миттєва відправка';

  @override
  String get hintMaxBatch => '8 = максимальний пакет';

  @override
  String get sendAudioOnlyWhenSoundDetected =>
      'Надсилати звук лише при виявленні звуку';

  @override
  String get savesBandwidth => 'Економить трафік.';

  @override
  String get silenceHoldTime => 'Час утримання тиші';

  @override
  String get streamAfterSilenceHint =>
      'Секунди продовження потокової передачі після припинення звуку';

  @override
  String get soundDetection => 'Виявлення звуку';
}
