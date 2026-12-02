// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Al-kutbay';

  @override
  String get proBadge => 'PRO';

  @override
  String get geminiLiveActive => 'LIVE ACTIVE';

  @override
  String get connecting => 'ПОДКЛЮЧЕНИЕ...';

  @override
  String get standbyMode => 'STANDBY';

  @override
  String get geminiIsWatching => 'НАБЛЮДАЕТ';

  @override
  String get visionReady => 'ЗРЕНИЕ ГОТОВО';

  @override
  String get geminiLiveOn => 'LIVE ВКЛЮЧЁН';

  @override
  String get sayHello => 'Скажите привет, чтобы начать разговор';

  @override
  String get establishingConnection => 'УСТАНОВКА БЕЗОПАСНОГО СОЕДИНЕНИЯ';

  @override
  String get connectingToGemini => 'Подключение к Live API...';

  @override
  String get tapToInitialize => 'НАЖМИТЕ ДЛЯ ЗАПУСКА';

  @override
  String get startRealtime => 'Запустите мультимодальный ИИ в реальном времени';

  @override
  String get connectBtn => 'ПОДКЛЮЧИТЬ';

  @override
  String get listenBtn => 'СЛУШАТЬ';

  @override
  String get talkBtn => 'ГОВОРИТЬ';

  @override
  String get frontBtn => 'ПЕРЕД';

  @override
  String get backBtn => 'ЗАДНЯЯ';

  @override
  String get settings => 'Настройки';

  @override
  String get cancel => 'Отмена';

  @override
  String get save => 'Сохранить';

  @override
  String get back => 'Назад';

  @override
  String get refresh => 'Обновить';

  @override
  String get delete => 'Удалить';

  @override
  String get stop => 'Стоп';

  @override
  String get play => 'Воспроизвести';

  @override
  String get deleteVoiceLog => 'Удалить голосовую запись?';

  @override
  String get voiceLogDeleted => 'Голосовая запись удалена';

  @override
  String get couldNotDeleteVoiceLog => 'Не удалось удалить голосовую запись';

  @override
  String get userVoice => 'Голос пользователя';

  @override
  String get agentVoice => 'Голос агента';

  @override
  String get voiceRecording => 'Голосовая запись';

  @override
  String get connections => 'Подключения';

  @override
  String get getFreeApiKey => 'Получить бесплатный ключ API Gemini';

  @override
  String get apiKey => 'Ключ API';

  @override
  String get saveApiKey => 'Сохранить API-ключ';

  @override
  String get apiKeySaved => 'API-ключ успешно сохранён';

  @override
  String get apiEndpoint => 'Конечная точка API';

  @override
  String get endpointUrl => 'URL конечной точки';

  @override
  String get loadModules => 'Загрузить модули';

  @override
  String get modulesLoaded => 'Модули загружены из конечной точки.';

  @override
  String get availableModules => 'Доступные Модули';

  @override
  String get selectModule => 'Выбрать модуль';

  @override
  String get subscription => 'Подписка';

  @override
  String get subscriptionStatus => 'Статус подписки';

  @override
  String get active => 'Активна';

  @override
  String get inactive => 'Неактивна';

  @override
  String get restorePurchase => 'Восстановить покупку';

  @override
  String get manageSubscription => 'Управление подпиской';

  @override
  String get subscriptionRefreshed => 'Статус подписки обновлён.';

  @override
  String get purchaseRestored => 'Покупка успешно восстановлена.';

  @override
  String get noPurchaseFound => 'Активная покупка не найдена.';

  @override
  String get unableToOpenBrowser =>
      'Не удалось открыть браузер для выбранной ссылки.';

  @override
  String get support => 'Поддержка';

  @override
  String get sendFeedback => 'Отправить отзыв';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get termsOfService => 'Условия обслуживания';

  @override
  String get language => 'Язык';

  @override
  String get selectLanguage => 'Выберите язык';

  @override
  String get view => 'Просмотр';

  @override
  String get close => 'Закрыть';

  @override
  String get streamingMetrics => 'Метрики потоковой передачи';

  @override
  String get languageAndSupport => 'Язык и поддержка';

  @override
  String get saveAllSettings => 'Сохранить все настройки';

  @override
  String get allSettingsSaved => 'Все настройки подключения сохранены!';

  @override
  String get micChunkAccumulation => 'Накопление фрагментов микрофона';

  @override
  String get immediateLowestLatency => 'Немедленно (минимальная задержка)';

  @override
  String nxBatch(int n) {
    return 'Пакет $n×';
  }

  @override
  String get hintInstantSend => '1 = мгновенная отправка';

  @override
  String get hintMaxBatch => '8 = максимальный пакет';

  @override
  String get sendAudioOnlyWhenSoundDetected =>
      'Отправлять звук только при обнаружении звука';

  @override
  String get savesBandwidth => 'Экономит трафик.';

  @override
  String get soundDetection => 'Обнаружение звука';
}
