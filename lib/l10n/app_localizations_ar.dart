// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get geminiLiveActive => 'LIVE ACTIVE';

  @override
  String get connecting => 'جارٍ الاتصال...';

  @override
  String get standbyMode => 'STANDBY';

  @override
  String get geminiLiveOn => 'LIVE مفعّل';

  @override
  String get sayHello => 'قل مرحباً لبدء المحادثة';

  @override
  String get establishingConnection => 'جارٍ إنشاء اتصال آمن';

  @override
  String get connectingToGemini => 'جارٍ الاتصال بـ Live API...';

  @override
  String get tapToInitialize => 'انقر للبدء';

  @override
  String get startRealtime =>
      'ابدأ الذكاء الاصطناعي متعدد الوسائط في الوقت الفعلي';

  @override
  String get connectBtn => 'اتصال';

  @override
  String get listenBtn => 'استماع';

  @override
  String get settings => 'الإعدادات';

  @override
  String get save => 'حفظ';

  @override
  String get stop => 'إيقاف';

  @override
  String get connections => 'الاتصالات';

  @override
  String get getFreeApiKey => 'احصل على مفتاح API مجاني لـ Gemini';

  @override
  String get apiKey => 'مفتاح API';

  @override
  String get saveApiKey => 'حفظ مفتاح API';

  @override
  String get apiKeySaved => 'تم حفظ مفتاح API بنجاح';

  @override
  String get apiEndpoint => 'نقطة نهاية API';

  @override
  String get endpointUrl => 'عنوان نقطة النهاية';

  @override
  String get availableModules => 'الوحدات المتاحة';

  @override
  String get selectModule => 'اختر وحدة';

  @override
  String get unableToOpenBrowser => 'تعذر فتح المتصفح للرابط المحدد.';

  @override
  String get support => 'الدعم';

  @override
  String get sendFeedback => 'إرسال ملاحظات';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get termsOfService => 'شروط الخدمة';

  @override
  String get language => 'اللغة';

  @override
  String get selectLanguage => 'اختر اللغة';

  @override
  String get close => 'إغلاق';

  @override
  String get streamingMetrics => 'مقاييس البث';

  @override
  String get languageAndSupport => 'اللغة والدعم';

  @override
  String get saveAllSettings => 'حفظ جميع الإعدادات';

  @override
  String get allSettingsSaved => 'تم حفظ جميع إعدادات الاتصال!';

  @override
  String get micChunkAccumulation => 'تجميع مقاطع الميكروفون';

  @override
  String get immediateLowestLatency => 'فوري (أقل زمن استجابة)';

  @override
  String nxBatch(int n) {
    return 'دُفعة ×$n';
  }

  @override
  String get hintInstantSend => '1 = إرسال فوري';

  @override
  String get hintMaxBatch => '8 = أقصى تجميع';

  @override
  String get sendAudioOnlyWhenSoundDetected =>
      'إرسال الصوت عند اكتشاف الصوت فقط';

  @override
  String get savesBandwidth => 'يوفر عرض النطاق الترددي.';

  @override
  String get silenceHoldTime => 'مدة احتفاظ الصمت';

  @override
  String get streamAfterSilenceHint =>
      'عدد الثواني لمواصلة البث بعد توقف الصوت';

  @override
  String get soundDetection => 'اكتشاف الصوت';
}
