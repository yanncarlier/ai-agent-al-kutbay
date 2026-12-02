import 'dart:io';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/chat_export_service.dart';

/// Lists the auto-saved text transcripts (one .txt per session) and lets the
/// user read or delete them. Text only — no voice recordings are kept.
class ConversationLogsView extends StatefulWidget {
  const ConversationLogsView({super.key});

  @override
  State<ConversationLogsView> createState() => _ConversationLogsViewState();
}

class _ConversationLogsViewState extends State<ConversationLogsView> {
  final ChatExportService _exportService = ChatExportService();
  final List<File> _logFiles = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadLogFiles();
  }

  Future<void> _loadLogFiles() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final dirPath = await _exportService.getChatLogsDirectory();
      if (dirPath == null) {
        setState(() {
          _logFiles.clear();
          _isLoading = false;
          _error = 'couldNotOpenChatLogs';
        });
        return;
      }

      final dir = Directory(dirPath);
      if (!dir.existsSync()) {
        setState(() {
          _logFiles.clear();
          _isLoading = false;
        });
        return;
      }

      final files = dir
          .listSync()
          .whereType<File>()
          .where((file) => file.path.toLowerCase().endsWith('.txt'))
          .toList()
        ..sort((a, b) => b.statSync().modified.compareTo(a.statSync().modified));

      setState(() {
        _logFiles
          ..clear()
          ..addAll(files);
        _isLoading = false;
      });
    } catch (_) {
      setState(() {
        _logFiles.clear();
        _isLoading = false;
        _error = 'couldNotLoadConversationLogs';
      });
    }
  }

  Future<void> _confirmDelete(File file) async {
    final l10n = AppLocalizations.of(context)!;
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteConversationLog),
        content: Text(_fileLabel(file)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );

    if (shouldDelete != true) return;
    await _deleteLogFile(file);
  }

  Future<void> _deleteLogFile(File file) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      if (file.existsSync()) {
        await file.delete();
      }
      if (!mounted) return;

      setState(() {
        _logFiles.removeWhere((logFile) => logFile.path == file.path);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.conversationLogDeleted)),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.couldNotDeleteConversationLog)),
      );
    }
  }

  String _resolveError(String key) {
    final l10n = AppLocalizations.of(context)!;
    switch (key) {
      case 'couldNotOpenChatLogs':
        return l10n.couldNotOpenChatLogs;
      case 'couldNotLoadConversationLogs':
        return l10n.couldNotLoadConversationLogs;
      default:
        return key;
    }
  }

  /// '20261202_143305_chat.txt' → '2026-12-02 14:33'
  String _fileLabel(File file) {
    final fileName = file.path.split(Platform.pathSeparator).last;
    final match =
        RegExp(r'^(\d{4})(\d{2})(\d{2})_(\d{2})(\d{2})(\d{2})').firstMatch(fileName);
    if (match == null) return fileName;
    return '${match.group(1)}-${match.group(2)}-${match.group(3)} '
        '${match.group(4)}:${match.group(5)}';
  }

  String _formatBytes(int bytes) {
    if (bytes >= 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    }
    return '$bytes B';
  }

  @override
  Widget build(BuildContext context) {
    const background = Color(0xFF121212);
    const accent = Color(0xFFA855F7);

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(context, accent),
            Expanded(child: _buildBody(accent)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, Color accent) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Row(
        children: [
          IconButton(
            tooltip: l10n.back,
            icon: const Icon(Icons.arrow_back),
            color: Colors.white,
            onPressed: () => Navigator.of(context).pop(),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              l10n.conversationLogs,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          IconButton(
            tooltip: l10n.refresh,
            icon: const Icon(Icons.refresh),
            color: accent,
            onPressed: _loadLogFiles,
          ),
        ],
      ),
    );
  }

  Widget _buildBody(Color accent) {
    final l10n = AppLocalizations.of(context)!;
    if (_isLoading) {
      return Center(
        child: CircularProgressIndicator(color: accent),
      );
    }

    if (_error != null) {
      return _buildEmptyState(
        icon: Icons.error_outline,
        title: _resolveError(_error!),
        accent: Colors.redAccent,
      );
    }

    if (_logFiles.isEmpty) {
      return _buildEmptyState(
        icon: Icons.article_outlined,
        title: l10n.noConversationLogsYet,
        accent: accent,
      );
    }

    return RefreshIndicator(
      color: accent,
      onRefresh: _loadLogFiles,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        itemCount: _logFiles.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final file = _logFiles[index];
          return _LogFileTile(
            file: file,
            label: _fileLabel(file),
            size: _formatBytes(file.statSync().size),
            accent: accent,
            onOpenPressed: () => _openLogFile(file),
            onDeletePressed: () => _confirmDelete(file),
            l10n: l10n,
          );
        },
      ),
    );
  }

  Future<void> _openLogFile(File file) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final content = await file.readAsString();
      if (!mounted) return;
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (context) => _TranscriptViewerPage(
            title: _fileLabel(file),
            content: content,
            accent: const Color(0xFFA855F7),
            l10n: l10n,
          ),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.couldNotLoadConversationLogs)),
      );
    }
  }

  Widget _buildEmptyState({
    required IconData icon,
    required String title,
    required Color accent,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: accent, size: 40),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LogFileTile extends StatelessWidget {
  const _LogFileTile({
    required this.file,
    required this.label,
    required this.size,
    required this.accent,
    required this.onOpenPressed,
    required this.onDeletePressed,
    required this.l10n,
  });

  final File file;
  final String label;
  final String size;
  final Color accent;
  final VoidCallback onOpenPressed;
  final VoidCallback onDeletePressed;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white12),
      ),
      child: ListTile(
        minVerticalPadding: 14,
        leading: IconButton.filled(
          tooltip: l10n.view,
          icon: const Icon(Icons.article_outlined),
          color: Colors.white,
          style: IconButton.styleFrom(
            backgroundColor: Colors.white.withValues(alpha: 0.10),
          ),
          onPressed: onOpenPressed,
        ),
        trailing: IconButton(
          tooltip: l10n.delete,
          icon: const Icon(Icons.delete_outline),
          color: Colors.redAccent.withValues(alpha: 0.85),
          onPressed: onDeletePressed,
        ),
        title: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            '$size - ${file.path.split(Platform.pathSeparator).last}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.38),
              fontSize: 11,
            ),
          ),
        ),
      ),
    );
  }
}

class _TranscriptViewerPage extends StatelessWidget {
  const _TranscriptViewerPage({
    required this.title,
    required this.content,
    required this.accent,
    required this.l10n,
  });

  final String title;
  final String content;
  final Color accent;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E1E1E),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white70),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: Colors.white.withValues(alpha: 0.07),
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          children: [
            SelectableText(
              content,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
