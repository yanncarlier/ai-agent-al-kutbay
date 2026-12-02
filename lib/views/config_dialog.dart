import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import 'preferences_screen.dart';
import 'connections_screen.dart';
import 'streaming_metrics_screen.dart';

class ConfigDialog extends StatefulWidget {
  const ConfigDialog({super.key});

  @override
  State<ConfigDialog> createState() => _ConfigDialogState();
}

class _ConfigDialogState extends State<ConfigDialog> {
  late AppLocalizations _l10n;

  static const _darkSurface = Color(0xFF1E1E1E);
  static const _versionLabel = 'Version 4.2.0';

  @override
  Widget build(BuildContext context) {
    _l10n = AppLocalizations.of(context)!;

    return AlertDialog(
      backgroundColor: _darkSurface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Row(
        children: [
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [Color(0xFFA855F7), Color(0xFF7C3AED)],
            ).createShader(bounds),
            child: const Text(
              'AL-KUTBAY',
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.8,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(_l10n.settings,
              style: const TextStyle(color: Colors.white, fontSize: 17)),
        ],
      ),
      content: SizedBox(
        width: double.maxFinite,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── CONNECTIONS ───────────────────────────────────────────────
              _settingsActionTile(
                icon: Icons.wifi_outlined,
                title: _l10n.connections,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ConnectionsScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 16),

              // ── STREAMING ──────────────────────────────────────────────
              _settingsActionTile(
                icon: Icons.speed_outlined,
                title: _l10n.streamingMetrics,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const StreamingMetricsScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 16),

              // ── PREFERENCES LINK ─────────────────────────────────────────
              _settingsActionTile(
                icon: Icons.tune_outlined,
                title: _l10n.languageAndSupport,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PreferencesScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),
              Center(
                child: Text(
                  _versionLabel,
                  style: const TextStyle(color: Colors.white38, fontSize: 12),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(_l10n.close,
              style: const TextStyle(color: Colors.grey)),
        ),
      ],
    );
  }

  Widget _settingsActionTile({
    required IconData icon,
    required String title,
    String? subtitle,
    VoidCallback? onTap,
    Widget? trailing,
  }) {
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: Colors.white70, size: 22),
      title: Text(
        title,
        style: const TextStyle(color: Colors.white, fontSize: 14),
      ),
      subtitle: subtitle == null
          ? null
          : Text(
              subtitle,
              style: const TextStyle(color: Colors.white60, fontSize: 12),
            ),
      trailing: trailing ??
          const Icon(
            Icons.chevron_right,
            color: Colors.white60,
          ),
      onTap: onTap,
    );
  }


}

