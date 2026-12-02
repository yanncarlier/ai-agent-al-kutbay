// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'Al-kutbay';

  @override
  String get proBadge => 'PRO';

  @override
  String get geminiLiveActive => 'LIVE ACTIVE';

  @override
  String get connecting => '연결 중...';

  @override
  String get standbyMode => 'STANDBY';

  @override
  String get geminiIsWatching => '관찰 중';

  @override
  String get visionReady => '비전 준비 완료';

  @override
  String get geminiLiveOn => 'LIVE 켜짐';

  @override
  String get sayHello => '안녕이라고 말해서 대화를 시작하세요';

  @override
  String get establishingConnection => '보안 연결 설정 중';

  @override
  String get connectingToGemini => 'Live API에 연결 중...';

  @override
  String get tapToInitialize => '탭하여 시작';

  @override
  String get startRealtime => '실시간 멀티모달 AI를 시작하세요';

  @override
  String get connectBtn => '연결';

  @override
  String get listenBtn => '듣기';

  @override
  String get talkBtn => '말하기';

  @override
  String get frontBtn => '전면';

  @override
  String get backBtn => '후면';

  @override
  String get settings => '설정';

  @override
  String get cancel => '취소';

  @override
  String get save => '저장';

  @override
  String get back => '뒤로';

  @override
  String get refresh => '새로고침';

  @override
  String get delete => '삭제';

  @override
  String get stop => '중지';

  @override
  String get play => '재생';

  @override
  String get deleteVoiceLog => '음성 로그를 삭제하시겠습니까?';

  @override
  String get voiceLogDeleted => '음성 로그가 삭제되었습니다';

  @override
  String get couldNotDeleteVoiceLog => '음성 로그를 삭제할 수 없습니다';

  @override
  String get userVoice => '사용자 음성';

  @override
  String get agentVoice => '에이전트 음성';

  @override
  String get voiceRecording => '음성 녹음';

  @override
  String get connections => '연결';

  @override
  String get getFreeApiKey => '무료 Gemini API 키 받기';

  @override
  String get apiKey => 'API 키';

  @override
  String get saveApiKey => 'API 키 저장';

  @override
  String get apiKeySaved => 'API 키가 성공적으로 저장되었습니다';

  @override
  String get apiEndpoint => 'API 엔드포인트';

  @override
  String get endpointUrl => '엔드포인트 URL';

  @override
  String get loadModules => '모듈 불러오기';

  @override
  String get modulesLoaded => '엔드포인트에서 모듈이 로드되었습니다.';

  @override
  String get availableModules => '사용 가능한 모듈';

  @override
  String get selectModule => '모듈 선택';

  @override
  String get subscription => '구독';

  @override
  String get subscriptionStatus => '구독 상태';

  @override
  String get active => '활성';

  @override
  String get inactive => '비활성';

  @override
  String get restorePurchase => '구매 복원';

  @override
  String get manageSubscription => '구독 관리';

  @override
  String get subscriptionRefreshed => '구독 상태가 새로고침되었습니다.';

  @override
  String get purchaseRestored => '구매가 성공적으로 복원되었습니다.';

  @override
  String get noPurchaseFound => '활성 구매를 찾을 수 없습니다.';

  @override
  String get unableToOpenBrowser => '선택한 링크의 브라우저를 열 수 없습니다.';

  @override
  String get support => '지원';

  @override
  String get sendFeedback => '피드백 보내기';

  @override
  String get privacyPolicy => '개인정보 처리방침';

  @override
  String get termsOfService => '서비스 이용약관';

  @override
  String get language => '언어';

  @override
  String get selectLanguage => '언어 선택';

  @override
  String get view => '보기';

  @override
  String get close => '닫기';

  @override
  String get streamingMetrics => '스트리밍 지표';

  @override
  String get languageAndSupport => '언어 및 지원';

  @override
  String get saveAllSettings => '모든 설정 저장';

  @override
  String get allSettingsSaved => '모든 연결 설정이 저장되었습니다!';

  @override
  String get micChunkAccumulation => '마이크 청크 누적';

  @override
  String get immediateLowestLatency => '즉시 (최저 지연 시간)';

  @override
  String nxBatch(int n) {
    return '$n× 배치';
  }

  @override
  String get hintInstantSend => '1 = 즉시 전송';

  @override
  String get hintMaxBatch => '8 = 최대 배치';

  @override
  String get sendAudioOnlyWhenSoundDetected => '소리가 감지될 때만 오디오 전송';

  @override
  String get savesBandwidth => '대역폭을 절약합니다.';

  @override
  String get soundDetection => '소리 감지';
}
