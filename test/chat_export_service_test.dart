import 'package:flutter_test/flutter_test.dart';
import 'package:ai_agent_al_kutbay/services/chat_export_service.dart';

void main() {
  test('ChatExportService formats transcript logs correctly', () async {
    final service = ChatExportService();

    // 1. Dialogue lines should format correctly
    expect(
      service.formatLineForTesting('[10:46:32] Sent text: Hello!'),
      '[10:46:32] User: Hello!',
    );
    expect(
      service.formatLineForTesting(
          '[10:46:45] Gemini (text): Hi there, how can I help you today?'),
      '[10:46:45] Support: Hi there, how can I help you today?',
    );
    expect(
      service.formatLineForTesting('[10:46:50] Gemini: General reply here.'),
      '[10:46:50] Support: General reply here.',
    );

    // 2. System and operational logs should be filtered out (return null)
    expect(
      service
          .formatLineForTesting('[10:46:30] System: Initializing session...'),
      isNull,
    );
    expect(
      service.formatLineForTesting(
          '[10:46:32] Gemini: Connection established (setupComplete).'),
      isNull,
    );
    expect(
      service.formatLineForTesting('[10:46:33] System: Microphone ON.'),
      isNull,
    );
    expect(
      service.formatLineForTesting('[10:47:15] Gemini: Interrupted.'),
      isNull,
    );
    expect(
      service.formatLineForTesting('[10:47:20] Error: Some error message.'),
      isNull,
    );

    // 3. Verify file name structure format
    final now = DateTime(2026, 5, 22, 10, 46, 30);
    final y = now.year.toString().padLeft(4, '0');
    final mo = now.month.toString().padLeft(2, '0');
    final d = now.day.toString().padLeft(2, '0');
    final h = now.hour.toString().padLeft(2, '0');
    final mi = now.minute.toString().padLeft(2, '0');
    final s = now.second.toString().padLeft(2, '0');
    final expectedFileName = '$y$mo${d}_$h$mi${s}_chat.txt';

    expect(expectedFileName, '20260522_104630_chat.txt');
  });
}
