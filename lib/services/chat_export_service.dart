import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

/// Saves chat transcripts to a UTF-8 plain-text file.
///
/// File name format: YYYYMMDD_HHmmss_chat.txt  (ISO 8601-derived, sorts chronologically)
/// File content format:
///   [HH:mm:ss] Speaker: message
///   [HH:mm:ss] Speaker: message
class ChatExportService {
  /// Saves [transcript] lines to a .txt file.
  ///
  /// When [sessionStart] is provided it derives a stable per-session file
  /// name, so repeated saves overwrite the same file instead of creating one
  /// file per save.
  ///
  /// Returns the absolute path of the saved file, or null on failure.
  Future<String?> saveTranscript(
    List<String> transcript, {
    DateTime? sessionStart,
  }) async {
    if (transcript.isEmpty) return null;

    try {
      // ── 1. Build ISO 8601-style filename ────────────────────────────────
      final fileName = _buildFileName(sessionStart ?? DateTime.now());

      // ── 2. Resolve writable directory (private app storage, no permission needed) ──
      final dir = await getApplicationDocumentsDirectory();
      final chatDir = Directory('${dir.path}/chat_logs');
      if (!chatDir.existsSync()) {
        chatDir.createSync(recursive: true);
      }
      final file = File('${chatDir.path}/$fileName');

      // ── 3. Build file content ────────────────────────────────────────────
      final buffer = StringBuffer();
      for (final line in transcript) {
        final formattedLine = _formatLineForExport(line);
        if (formattedLine != null) {
          buffer.writeln(formattedLine);
        }
      }
      if (buffer.isEmpty) return null;

      // ── 4. Write UTF-8 ───────────────────────────────────────────────────
      await file.writeAsString(buffer.toString(), encoding: utf8);

      debugPrint('ChatExportService: Saved → ${file.path}');
      return file.path;
    } catch (e, stack) {
      debugPrint('ChatExportService error: $e\n$stack');
      return null;
    }
  }

  /// Formats log lines to the requested "User:" and "Support:" layout.
  /// Returns null if the line is an operational/system event to filter it out.
  String? _formatLineForExport(String line) {
    final match = RegExp(r'^\[(\d{2}:\d{2}:\d{2})\]\s*(.*)$').firstMatch(line);
    if (match == null) return null;

    final timestamp = match.group(1);
    final content = match.group(2) ?? '';

    if (content.startsWith('Sent text: ')) {
      final userText = content.substring('Sent text: '.length);
      return '[$timestamp] User: $userText';
    } else if (content.startsWith('Gemini (text): ')) {
      final supportText = content.substring('Gemini (text): '.length);
      return '[$timestamp] Support: $supportText';
    } else if (content.startsWith('Gemini: ') &&
        !content.contains('Connection established') &&
        !content.contains('Interrupted')) {
      final geminiText = content.substring('Gemini: '.length);
      return '[$timestamp] Support: $geminiText';
    }

    // Filter out all other system, connection, microphone, or error events
    return null;
  }

  /// Returns the directory where chat logs are saved.
  Future<String?> getChatLogsDirectory() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      return '${dir.path}/chat_logs';
    } catch (_) {
      return null;
    }
  }

  // ── Helpers ──────────────────────────────────────────────────────────────

  /// YYYYMMDD_HHmmss_chat.txt
  String _buildFileName(DateTime dt) {
    final y = dt.year.toString().padLeft(4, '0');
    final mo = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    final h = dt.hour.toString().padLeft(2, '0');
    final mi = dt.minute.toString().padLeft(2, '0');
    final s = dt.second.toString().padLeft(2, '0');
    return '$y$mo${d}_$h$mi${s}_chat.txt';
  }

  /// Package-private visible helper to format operational lines in unit tests.
  @visibleForTesting
  String? formatLineForTesting(String line) => _formatLineForExport(line);
}
