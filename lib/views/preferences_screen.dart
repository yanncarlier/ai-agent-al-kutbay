import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../controllers/app_locale_controller.dart';
import '../l10n/app_localizations.dart';

/// Full-screen that hosts Language selection and Support links —
/// sections that were previously inside the settings dialog.
class PreferencesScreen extends StatelessWidget {
  const PreferencesScreen({super.key});

  static const _purple = Color(0xFFA855F7);
  static const _darkBg = Color(0xFF121212);
  static const _darkSurface = Color(0xFF1E1E1E);
  static const _darkSurface2 = Color(0xFF2A2A2A);

  static const _languageOptions = <({String code, String label})>[
    (code: 'en', label: 'English'),
    (code: 'ar', label: 'العربية'),
    (code: 'de', label: 'Deutsch'),
    (code: 'es', label: 'Español'),
    (code: 'fr', label: 'Français'),
    (code: 'hi', label: 'हिन्दी'),
    (code: 'it', label: 'Italiano'),
    (code: 'ja', label: '日本語'),
    (code: 'ko', label: '한국어'),
    (code: 'pt', label: 'Português'),
    (code: 'ru', label: 'Русский'),
    (code: 'th', label: 'ไทย'),
    (code: 'uk', label: 'Українська'),
    (code: 'zh-Hans', label: '中文（简体）'),
    (code: 'zh-Hant', label: '中文（繁體）'),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: _darkBg,
      appBar: AppBar(
        backgroundColor: _darkSurface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white70),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          l10n.languageAndSupport,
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
          // ── LANGUAGE ───────────────────────────────────────────────────
          _sectionLabel(l10n.language),
          _buildLanguageCard(context, l10n),

          const SizedBox(height: 32),

          // ── SUPPORT ────────────────────────────────────────────────────
          _sectionLabel(l10n.support),
          _buildSupportCard(context, l10n),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  // ── HELPERS ──────────────────────────────────────────────────────────────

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

  Widget _buildLanguageCard(BuildContext context, AppLocalizations l10n) {
    final localeController = context.watch<AppLocaleController?>();
    final selectedCode = localeController?.locale?.languageCode ??
        Localizations.localeOf(context).languageCode;
    final selectedOption = _languageOptions.any(
      (option) => option.code == selectedCode,
    )
        ? selectedCode
        : 'en';

    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.selectLanguage,
            style: const TextStyle(color: Colors.white60, fontSize: 12),
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(
            value: selectedOption,
            dropdownColor: _darkSurface2,
            isExpanded: true,
            style: const TextStyle(color: Colors.white, fontSize: 14),
            decoration: _dropdownDeco(),
            icon: const Icon(Icons.language, color: _purple, size: 22),
            items: _languageOptions.map((option) {
              return DropdownMenuItem<String>(
                value: option.code,
                child: Text(
                  option.label,
                  style: const TextStyle(color: Colors.white),
                ),
              );
            }).toList(),
            onChanged: (languageCode) {
              if (languageCode == null) return;
              localeController?.setLocale(Locale(languageCode));
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSupportCard(BuildContext context, AppLocalizations l10n) {
    return _card(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          _linkTile(
            context,
            icon: Icons.feedback_outlined,
            title: l10n.sendFeedback,
            url: 'https://carlier.site/ai-live-agent/feedback_guide.html',
          ),
          _divider(),
          _linkTile(
            context,
            icon: Icons.privacy_tip_outlined,
            title: l10n.privacyPolicy,
            url: 'https://carlier.site/ai-live-agent/privacy_policy.html',
          ),
          _divider(),
          _linkTile(
            context,
            icon: Icons.description_outlined,
            title: l10n.termsOfService,
            url: 'https://carlier.site/ai-live-agent/terms_of_service.html',
          ),
        ],
      ),
    );
  }

  Widget _linkTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String url,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.white70, size: 22),
      title: Text(title,
          style: const TextStyle(color: Colors.white, fontSize: 14)),
      trailing:
          const Icon(Icons.open_in_new, color: Colors.white38, size: 18),
      onTap: () => _openUrl(context, url),
    );
  }

  Widget _card({required Widget child, EdgeInsets? padding}) => Container(
        decoration: BoxDecoration(
          color: _darkSurface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
        ),
        padding: padding ?? const EdgeInsets.all(16),
        child: child,
      );

  Widget _divider() => Divider(
        height: 1,
        color: Colors.white.withValues(alpha: 0.07),
        indent: 16,
        endIndent: 16,
      );

  InputDecoration _dropdownDeco() => InputDecoration(
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: _purple),
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 4),
      );

  Future<void> _openUrl(BuildContext context, String href) async {
    final l10n = AppLocalizations.of(context)!;
    final uri = Uri.parse(href);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.unableToOpenBrowser)),
      );
    }
  }
}
