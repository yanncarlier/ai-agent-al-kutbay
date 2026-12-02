// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appTitle => 'Al-kutbay';

  @override
  String get proBadge => 'PRO';

  @override
  String get geminiLiveActive => 'LIVE ACTIVE';

  @override
  String get connecting => 'กำลังเชื่อมต่อ...';

  @override
  String get standbyMode => 'STANDBY';

  @override
  String get geminiIsWatching => 'กำลังดู';

  @override
  String get visionReady => 'พร้อมใช้จดจำภาพ';

  @override
  String get geminiLiveOn => 'LIVE เปิดอยู่';

  @override
  String get sayHello => 'เริ่มต้นพูดคุยด้วยการทักทาย';

  @override
  String get establishingConnection => 'กำลังสร้างการเชื่อมต่อที่ปลอดภัย';

  @override
  String get connectingToGemini => 'กำลังเชื่อมต่อกับ Live API...';

  @override
  String get tapToInitialize => 'แตะเพื่อเริ่มต้น';

  @override
  String get startRealtime => 'เริ่มใช้ AI แบบเรียลไทม์';

  @override
  String get connectBtn => 'เชื่อมต่อ';

  @override
  String get listenBtn => 'ฟัง';

  @override
  String get talkBtn => 'พูด';

  @override
  String get frontBtn => 'หน้า';

  @override
  String get backBtn => 'หลัง';

  @override
  String get settings => 'ตั้งค่า';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get save => 'บันทึก';

  @override
  String get back => 'กลับ';

  @override
  String get refresh => 'รีเฟรช';

  @override
  String get delete => 'ลบ';

  @override
  String get stop => 'หยุด';

  @override
  String get play => 'เล่น';

  @override
  String get deleteVoiceLog => 'ลบบันทึกเสียง?';

  @override
  String get voiceLogDeleted => 'ลบบันทึกเสียงแล้ว';

  @override
  String get couldNotDeleteVoiceLog => 'ไม่สามารถลบบันทึกเสียงได้';

  @override
  String get userVoice => 'เสียงผู้ใช้';

  @override
  String get agentVoice => 'เสียงผู้ช่วย';

  @override
  String get voiceRecording => 'กำลังบันทึกเสียง';

  @override
  String get connections => 'การเชื่อมต่อ';

  @override
  String get getFreeApiKey => 'รับ API Key Gemini ฟรี';

  @override
  String get apiKey => 'API Key';

  @override
  String get saveApiKey => 'บันทึกคีย์ API';

  @override
  String get apiKeySaved => 'บันทึกคีย์ API สำเร็จแล้ว';

  @override
  String get apiEndpoint => 'API Endpoint';

  @override
  String get endpointUrl => 'URL Endpoint';

  @override
  String get loadModules => 'โหลดโมดูล';

  @override
  String get modulesLoaded => 'โหลดโมดูลจาก endpoint แล้ว';

  @override
  String get availableModules => 'โมดูลที่มี';

  @override
  String get selectModule => 'เลือกโมดูล';

  @override
  String get subscription => 'การสมัครสมาชิก';

  @override
  String get subscriptionStatus => 'สถานะการสมัครสมาชิก';

  @override
  String get active => 'ใช้งานอยู่';

  @override
  String get inactive => 'ไม่ใช้งาน';

  @override
  String get restorePurchase => 'เรียกคืนการสั่งซื้อ';

  @override
  String get manageSubscription => 'จัดการการสมัครสมาชิก';

  @override
  String get subscriptionRefreshed => 'สถานะการสมัครสมาชิกอัปเดตแล้ว';

  @override
  String get purchaseRestored => 'เรียกคืนการสั่งซื้อสำเร็จ';

  @override
  String get noPurchaseFound => 'ไม่พบการสั่งซื้อที่ใช้งานอยู่';

  @override
  String get unableToOpenBrowser =>
      'ไม่สามารถเปิดเบราว์เซอร์สำหรับลิงก์ที่เลือก';

  @override
  String get support => 'ช่วยเหลือ';

  @override
  String get sendFeedback => 'ส่งข้อเสนอแนะ';

  @override
  String get privacyPolicy => 'นโยบายความเป็นส่วนตัว';

  @override
  String get termsOfService => 'เงื่อนไขการใช้งาน';

  @override
  String get language => 'ภาษา';

  @override
  String get selectLanguage => 'เลือกภาษา';

  @override
  String get view => 'ดู';

  @override
  String get close => 'ปิด';

  @override
  String get streamingMetrics => 'ตัวชี้วัดการสตรีม';

  @override
  String get languageAndSupport => 'ภาษาและการสนับสนุน';

  @override
  String get saveAllSettings => 'บันทึกการตั้งค่าทั้งหมด';

  @override
  String get allSettingsSaved => 'บันทึกการตั้งค่าการเชื่อมต่อทั้งหมดแล้ว!';

  @override
  String get micChunkAccumulation => 'การสะสมชุดข้อมูลไมค์';

  @override
  String get immediateLowestLatency => 'ทันที (ความหน่วงต่ำสุด)';

  @override
  String nxBatch(int n) {
    return 'ชุด $n×';
  }

  @override
  String get hintInstantSend => '1 = ส่งทันที';

  @override
  String get hintMaxBatch => '8 = ชุดสูงสุด';

  @override
  String get sendAudioOnlyWhenSoundDetected =>
      'ส่งเสียงเมื่อตรวจพบเสียงเท่านั้น';

  @override
  String get savesBandwidth => 'ประหยัดแบนด์วิดท์';

  @override
  String get soundDetection => 'การตรวจจับเสียง';
}
