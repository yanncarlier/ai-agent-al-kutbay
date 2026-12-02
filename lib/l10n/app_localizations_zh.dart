// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Al-kutbay';

  @override
  String get proBadge => '专业版';

  @override
  String get geminiLiveActive => '实时激活';

  @override
  String get connecting => '连接中...';

  @override
  String get standbyMode => '待机';

  @override
  String get geminiIsWatching => '正在监视';

  @override
  String get visionReady => '视觉就绪';

  @override
  String get geminiLiveOn => '实时已开启';

  @override
  String get sayHello => '说一句你好开始对话';

  @override
  String get establishingConnection => '正在建立安全连接';

  @override
  String get connectingToGemini => '正在连接实时 API...';

  @override
  String get tapToInitialize => '点击以初始化';

  @override
  String get startRealtime => '开始你的实时多模态 AI';

  @override
  String get connectBtn => '连接';

  @override
  String get listenBtn => '听';

  @override
  String get talkBtn => '说';

  @override
  String get frontBtn => '前置';

  @override
  String get backBtn => '后置';

  @override
  String get settings => '设置';

  @override
  String get cancel => '取消';

  @override
  String get save => '保存';

  @override
  String get back => '返回';

  @override
  String get refresh => '刷新';

  @override
  String get delete => '删除';

  @override
  String get stop => '停止';

  @override
  String get play => '播放';

  @override
  String get deleteVoiceLog => '删除语音记录？';

  @override
  String get voiceLogDeleted => '语音记录已删除';

  @override
  String get couldNotDeleteVoiceLog => '无法删除语音记录';

  @override
  String get userVoice => '用户语音';

  @override
  String get agentVoice => '助手语音';

  @override
  String get voiceRecording => '语音录制';

  @override
  String get connections => '连接';

  @override
  String get getFreeApiKey => '获取免费的 Gemini API 密钥';

  @override
  String get apiKey => 'API 密钥';

  @override
  String get saveApiKey => '保存 API 密钥';

  @override
  String get apiKeySaved => 'API 密钥保存成功';

  @override
  String get apiEndpoint => 'API 端点';

  @override
  String get endpointUrl => '端点 URL';

  @override
  String get loadModules => '加载模块';

  @override
  String get modulesLoaded => '已从端点加载模块。';

  @override
  String get availableModules => '可用模块';

  @override
  String get selectModule => '选择模块';

  @override
  String get subscription => '订阅';

  @override
  String get subscriptionStatus => '订阅状态';

  @override
  String get active => '已启用';

  @override
  String get inactive => '未启用';

  @override
  String get restorePurchase => '恢复购买';

  @override
  String get manageSubscription => '管理订阅';

  @override
  String get subscriptionRefreshed => '订阅状态已刷新。';

  @override
  String get purchaseRestored => '购买已成功恢复。';

  @override
  String get noPurchaseFound => '未找到有效的购买。';

  @override
  String get unableToOpenBrowser => '无法打开所选链接对应的浏览器。';

  @override
  String get support => '支持';

  @override
  String get sendFeedback => '发送反馈';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get termsOfService => '服务条款';

  @override
  String get language => '语言';

  @override
  String get selectLanguage => '选择语言';

  @override
  String get view => '查看';

  @override
  String get close => '关闭';

  @override
  String get streamingMetrics => '流式传输指标';

  @override
  String get languageAndSupport => '语言与支持';

  @override
  String get saveAllSettings => '保存所有设置';

  @override
  String get allSettingsSaved => '所有连接设置已保存！';

  @override
  String get micChunkAccumulation => '麦克风数据块累积';

  @override
  String get immediateLowestLatency => '立即发送（最低延迟）';

  @override
  String nxBatch(int n) {
    return '$n× 批量';
  }

  @override
  String get hintInstantSend => '1 = 立即发送';

  @override
  String get hintMaxBatch => '8 = 最大批量';

  @override
  String get sendAudioOnlyWhenSoundDetected => '仅在检测到声音时发送音频';

  @override
  String get savesBandwidth => '节省带宽。';

  @override
  String get soundDetection => '声音检测';
}

/// The translations for Chinese, using the Han script (`zh_Hans`).
class AppLocalizationsZhHans extends AppLocalizationsZh {
  AppLocalizationsZhHans() : super('zh_Hans');

  @override
  String get appTitle => 'Al-kutbay';

  @override
  String get proBadge => '专业版';

  @override
  String get geminiLiveActive => '实时激活';

  @override
  String get connecting => '连接中...';

  @override
  String get standbyMode => '待机';

  @override
  String get geminiIsWatching => '正在监视';

  @override
  String get visionReady => '视觉就绪';

  @override
  String get geminiLiveOn => '实时已开启';

  @override
  String get sayHello => '说一句你好开始对话';

  @override
  String get establishingConnection => '正在建立安全连接';

  @override
  String get connectingToGemini => '正在连接实时 API...';

  @override
  String get tapToInitialize => '点击以初始化';

  @override
  String get startRealtime => '开始你的实时多模态 AI';

  @override
  String get connectBtn => '连接';

  @override
  String get listenBtn => '听';

  @override
  String get talkBtn => '说';

  @override
  String get frontBtn => '前置';

  @override
  String get backBtn => '后置';

  @override
  String get settings => '设置';

  @override
  String get cancel => '取消';

  @override
  String get save => '保存';

  @override
  String get back => '返回';

  @override
  String get refresh => '刷新';

  @override
  String get delete => '删除';

  @override
  String get stop => '停止';

  @override
  String get play => '播放';

  @override
  String get deleteVoiceLog => '删除语音记录？';

  @override
  String get voiceLogDeleted => '语音记录已删除';

  @override
  String get couldNotDeleteVoiceLog => '无法删除语音记录';

  @override
  String get userVoice => '用户语音';

  @override
  String get agentVoice => '助手语音';

  @override
  String get voiceRecording => '语音录制';

  @override
  String get connections => '连接';

  @override
  String get getFreeApiKey => '获取免费的 Gemini API 密钥';

  @override
  String get apiKey => 'API 密钥';

  @override
  String get saveApiKey => '保存 API 密钥';

  @override
  String get apiKeySaved => 'API 密钥保存成功';

  @override
  String get apiEndpoint => 'API 端点';

  @override
  String get endpointUrl => '端点 URL';

  @override
  String get loadModules => '加载模块';

  @override
  String get modulesLoaded => '已从端点加载模块。';

  @override
  String get availableModules => '可用模块';

  @override
  String get selectModule => '选择模块';

  @override
  String get subscription => '订阅';

  @override
  String get subscriptionStatus => '订阅状态';

  @override
  String get active => '已启用';

  @override
  String get inactive => '未启用';

  @override
  String get restorePurchase => '恢复购买';

  @override
  String get manageSubscription => '管理订阅';

  @override
  String get subscriptionRefreshed => '订阅状态已刷新。';

  @override
  String get purchaseRestored => '购买已成功恢复。';

  @override
  String get noPurchaseFound => '未找到有效的购买。';

  @override
  String get unableToOpenBrowser => '无法打开所选链接对应的浏览器。';

  @override
  String get support => '支持';

  @override
  String get sendFeedback => '发送反馈';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get termsOfService => '服务条款';

  @override
  String get language => '语言';

  @override
  String get selectLanguage => '选择语言';

  @override
  String get view => '查看';

  @override
  String get close => '关闭';

  @override
  String get streamingMetrics => '流式传输指标';

  @override
  String get languageAndSupport => '语言与支持';

  @override
  String get saveAllSettings => '保存所有设置';

  @override
  String get allSettingsSaved => '所有连接设置已保存！';

  @override
  String get micChunkAccumulation => '麦克风数据块累积';

  @override
  String get immediateLowestLatency => '立即发送（最低延迟）';

  @override
  String nxBatch(int n) {
    return '$n× 批量';
  }

  @override
  String get hintInstantSend => '1 = 立即发送';

  @override
  String get hintMaxBatch => '8 = 最大批量';

  @override
  String get sendAudioOnlyWhenSoundDetected => '仅在检测到声音时发送音频';

  @override
  String get savesBandwidth => '节省带宽。';

  @override
  String get soundDetection => '声音检测';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appTitle => 'Al-kutbay';

  @override
  String get proBadge => '專業版';

  @override
  String get geminiLiveActive => '即時已啟用';

  @override
  String get connecting => '連接中...';

  @override
  String get standbyMode => '待機';

  @override
  String get geminiIsWatching => '正在監視';

  @override
  String get visionReady => '視覺就緒';

  @override
  String get geminiLiveOn => '即時已開啟';

  @override
  String get sayHello => '說聲你好開始對話';

  @override
  String get establishingConnection => '正在建立安全連線';

  @override
  String get connectingToGemini => '正在連接即時 API...';

  @override
  String get tapToInitialize => '點擊以初始化';

  @override
  String get startRealtime => '開始你的即時多模態 AI';

  @override
  String get connectBtn => '連接';

  @override
  String get listenBtn => '聽';

  @override
  String get talkBtn => '說';

  @override
  String get frontBtn => '前置';

  @override
  String get backBtn => '後置';

  @override
  String get settings => '設定';

  @override
  String get cancel => '取消';

  @override
  String get save => '儲存';

  @override
  String get back => '返回';

  @override
  String get refresh => '重新整理';

  @override
  String get delete => '刪除';

  @override
  String get stop => '停止';

  @override
  String get play => '播放';

  @override
  String get deleteVoiceLog => '刪除語音記錄？';

  @override
  String get voiceLogDeleted => '語音記錄已刪除';

  @override
  String get couldNotDeleteVoiceLog => '無法刪除語音記錄';

  @override
  String get userVoice => '使用者語音';

  @override
  String get agentVoice => '代理/助手語音';

  @override
  String get voiceRecording => '語音錄製';

  @override
  String get connections => '連線';

  @override
  String get getFreeApiKey => '取得免費的 Gemini API 金鑰';

  @override
  String get apiKey => 'API 金鑰';

  @override
  String get saveApiKey => '儲存 API 金鑰';

  @override
  String get apiKeySaved => 'API 金鑰儲存成功';

  @override
  String get apiEndpoint => 'API 端點';

  @override
  String get endpointUrl => '端點 URL';

  @override
  String get loadModules => '載入模組';

  @override
  String get modulesLoaded => '已從端點載入模組。';

  @override
  String get availableModules => '可用模組';

  @override
  String get selectModule => '選擇模組';

  @override
  String get subscription => '訂閱';

  @override
  String get subscriptionStatus => '訂閱狀態';

  @override
  String get active => '啟用中';

  @override
  String get inactive => '未啟用';

  @override
  String get restorePurchase => '還原購買';

  @override
  String get manageSubscription => '管理訂閱';

  @override
  String get subscriptionRefreshed => '訂閱狀態已更新。';

  @override
  String get purchaseRestored => '購買已成功還原。';

  @override
  String get noPurchaseFound => '找不到有效的購買。';

  @override
  String get unableToOpenBrowser => '無法使用瀏覽器開啟所選連結。';

  @override
  String get support => '支援';

  @override
  String get sendFeedback => '送出回饋';

  @override
  String get privacyPolicy => '隱私政策';

  @override
  String get termsOfService => '服務條款';

  @override
  String get language => '語言';

  @override
  String get selectLanguage => '選擇語言';

  @override
  String get view => '檢視';

  @override
  String get close => '關閉';

  @override
  String get streamingMetrics => '串流指標';

  @override
  String get languageAndSupport => '語言與支援';

  @override
  String get saveAllSettings => '儲存所有設定';

  @override
  String get allSettingsSaved => '所有連線設定已儲存！';

  @override
  String get micChunkAccumulation => '麥克風資料塊累積';

  @override
  String get immediateLowestLatency => '立即傳送（最低延遲）';

  @override
  String nxBatch(int n) {
    return '$n× 批次';
  }

  @override
  String get hintInstantSend => '1 = 立即傳送';

  @override
  String get hintMaxBatch => '8 = 最大批次';

  @override
  String get sendAudioOnlyWhenSoundDetected => '僅在偵測到聲音時傳送音訊';

  @override
  String get savesBandwidth => '節省頻寬。';

  @override
  String get soundDetection => '聲音偵測';
}
