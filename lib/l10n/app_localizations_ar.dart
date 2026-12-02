// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Al-kutbay';

  @override
  String get proBadge => 'PRO';

  @override
  String get geminiLiveActive => 'LIVE ACTIVE';

  @override
  String get connecting => 'جارٍ الاتصال...';

  @override
  String get standbyMode => 'STANDBY';

  @override
  String get geminiIsWatching => 'يراقب';

  @override
  String get visionReady => 'الرؤية جاهزة';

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
  String get talkBtn => 'تحدث';

  @override
  String get frontBtn => 'أمامية';

  @override
  String get backBtn => 'خلفية';

  @override
  String get settings => 'الإعدادات';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get back => 'رجوع';

  @override
  String get refresh => 'تحديث';

  @override
  String get delete => 'حذف';

  @override
  String get stop => 'إيقاف';

  @override
  String get play => 'تشغيل';

  @override
  String get deleteVoiceLog => 'حذف سجل الصوت؟';

  @override
  String get voiceLogDeleted => 'تم حذف سجل الصوت';

  @override
  String get couldNotDeleteVoiceLog => 'تعذر حذف سجل الصوت';

  @override
  String get userVoice => 'صوت المستخدم';

  @override
  String get agentVoice => 'صوت الوكيل';

  @override
  String get voiceRecording => 'تسجيل صوتي';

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
  String get loadModules => 'تحميل الوحدات';

  @override
  String get modulesLoaded => 'تم تحميل الوحدات من نقطة النهاية.';

  @override
  String get availableModules => 'الوحدات المتاحة';

  @override
  String get selectModule => 'اختر وحدة';

  @override
  String get subscription => 'الاشتراك';

  @override
  String get subscriptionStatus => 'حالة الاشتراك';

  @override
  String get active => 'نشط';

  @override
  String get inactive => 'غير نشط';

  @override
  String get restorePurchase => 'استعادة الشراء';

  @override
  String get manageSubscription => 'إدارة الاشتراك';

  @override
  String get subscriptionRefreshed => 'تم تحديث حالة الاشتراك.';

  @override
  String get purchaseRestored => 'تم استعادة الشراء بنجاح.';

  @override
  String get noPurchaseFound => 'لم يتم العثور على شراء نشط.';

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
  String get view => 'عرض';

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
  String get soundDetection => 'اكتشاف الصوت';
}
