import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../controllers/gemini_live_controller.dart';
import '../l10n/app_localizations.dart';

const _kAvailableModules = [
  'gemini-2.5-flash',
  'gemini-2.5-flash-native-audio-latest',
  'gemini-2.0-flash',
  'gemini-2.0-flash-exp',
];

class ConnectionsScreen extends StatefulWidget {
  const ConnectionsScreen({super.key});

  @override
  State<ConnectionsScreen> createState() => _ConnectionsScreenState();
}

class _ConnectionsScreenState extends State<ConnectionsScreen> {
  late TextEditingController _apiKeyController;
  late TextEditingController _baseUrlController;
  late String _selectedModule;
  late AppLocalizations _l10n;

  static const _purple = Color(0xFFA855F7);
  static const _darkBg = Color(0xFF121212);
  static const _darkSurface = Color(0xFF1E1E1E);
  static const _darkSurface2 = Color(0xFF2A2A2A);

  @override
  void initState() {
    super.initState();
    final controller = context.read<GeminiLiveController>();
    _apiKeyController = TextEditingController(text: controller.apiKey);
    _baseUrlController = TextEditingController(text: controller.baseUrl);
    _selectedModule = controller.modelName;
    if (!_kAvailableModules.contains(_selectedModule)) {
      _selectedModule = _kAvailableModules.first;
    }
  }

  @override
  void dispose() {
    _apiKeyController.dispose();
    _baseUrlController.dispose();
    super.dispose();
  }

  InputDecoration _inputDeco(String label, {String? hint}) => InputDecoration(
        labelText: label,
        hintText: hint,
        labelStyle: const TextStyle(color: Colors.grey, fontSize: 13),
        hintStyle: const TextStyle(color: Colors.white24, fontSize: 12),
        enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.12))),
        focusedBorder:
            const UnderlineInputBorder(borderSide: BorderSide(color: _purple)),
      );

  Widget _sectionLabel(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(
          text.toUpperCase(),
          style: const TextStyle(
            color: Colors.white38,
            fontSize: 10,
            letterSpacing: 1.8,
            fontWeight: FontWeight.w700,
          ),
        ),
      );

  Widget _card({required Widget child, EdgeInsets? padding}) => Container(
        decoration: BoxDecoration(
          color: _darkSurface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
        ),
        padding: padding ?? const EdgeInsets.all(16),
        child: child,
      );

  Future<void> _openGetApiKeyUrl() async {
    final uri = Uri.parse('http://aistudio.google.com/app/apikey');
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (!mounted) return;
      _showInfo(AppLocalizations.of(context)!.unableToOpenBrowser);
    }
  }

  void _showInfo(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void _saveConfig() {
    context.read<GeminiLiveController>().updateConfig(
          apiKey: _apiKeyController.text,
          modelName: _selectedModule,
          baseUrl: _baseUrlController.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    _l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: _darkBg,
      appBar: AppBar(
        backgroundColor: _darkSurface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white70),
          onPressed: () {
            _saveConfig();
            Navigator.pop(context);
          },
        ),
        title: Text(
          _l10n.connections,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 17,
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
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        children: [
          _sectionLabel(_l10n.connections),
          _card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.open_in_new, color: Colors.white, size: 16),
                    label: Text(_l10n.getFreeApiKey),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.white24),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () => _openGetApiKeyUrl(),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _apiKeyController,
                  obscureText: true,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  decoration: _inputDeco(_l10n.apiKey),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.key, size: 16, color: Colors.white),
                    label: const Text(
                      'Save API Key',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _purple.withValues(alpha: 0.2),
                      side: BorderSide(color: _purple.withValues(alpha: 0.5)),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    onPressed: () {
                      _saveConfig();
                      _showInfo('API Key saved successfully');
                    },
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          _sectionLabel(_l10n.apiEndpoint),
          _card(
            child: TextField(
              controller: _baseUrlController,
              keyboardType: TextInputType.url,
              style: const TextStyle(color: Colors.white, fontSize: 13),
              decoration: _inputDeco(
                _l10n.endpointUrl,
                hint: 'https://generativelanguage.googleapis.com',
              ),
            ),
          ),

          const SizedBox(height: 32),

          _sectionLabel(_l10n.availableModules),
          _card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: _selectedModule,
                  dropdownColor: _darkSurface2,
                  isExpanded: true,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  decoration: _inputDeco(_l10n.selectModule),
                  items: _kAvailableModules.map((module) {
                    return DropdownMenuItem(
                      value: module,
                      child: Text(module,
                          style: const TextStyle(color: Colors.white)),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _selectedModule = value);
                    }
                  },
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.refresh, size: 16, color: Colors.white70),
                    label: const Text(
                      'Load modules',
                      style: TextStyle(color: Colors.white, fontSize: 13),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: BorderSide(color: Colors.white.withValues(alpha: 0.2)),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    onPressed: () {
                      _saveConfig();
                      _showInfo('Modules loaded successfully');
                    },
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 36),

          // ── SAVE ALL BUTTON ───────────────────────────────────────────────
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.save_rounded, color: Colors.white, size: 20),
              label: const Text(
                'Save All Settings',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: _purple,
                shadowColor: _purple.withValues(alpha: 0.4),
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              onPressed: () {
                _saveConfig();
                _showInfo('All connection settings saved!');
              },
            ),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
