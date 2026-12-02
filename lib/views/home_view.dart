import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/gemini_live_controller.dart';
import '../l10n/app_localizations.dart';
import 'config_dialog.dart';
import 'conversation_logs_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  Future<void> _tryStartSession(GeminiLiveController controller) async {
    if (!mounted) return;
    controller.startSession();
  }

  void _toggleSession(GeminiLiveController controller) {
    debugPrint(
      "AI Agent: Session toggle triggered. State: ${controller.state}",
    );
    if (controller.isActive || controller.state == GeminiState.connecting) {
      controller.stopSession();
    } else {
      _tryStartSession(controller);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<GeminiLiveController>();

    const deepCharcoal = Color(0xFF121212);
    const accentPurple = Color(0xFFA855F7);
    const deepPurple = Color(0xFF7C3AED);

    return Scaffold(
      backgroundColor: deepCharcoal,
      body: Stack(
        children: [
          // UI Content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 12),
                  _buildHeader(
                    context,
                    controller,
                    accentPurple,
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => _toggleSession(controller),
                      child: _buildAnswersFrame(
                        context,
                        controller,
                        accentPurple,
                        deepPurple,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  _buildFooter(context, controller, accentPurple),
                ],
              ),
            ),
          ),

          // Home Indicator (Visual only, no interaction)
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: IgnorePointer(
                child: Container(
                  width: 120,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── TEXT LOGO ────────────────────────────────────────────────────────────

  /// The app logo as styled text, tinted with the brand gradient.
  Widget _buildTextLogo({
    required Color accent,
    required Color deep,
    double fontSize = 18,
  }) {
    return ShaderMask(
      shaderCallback: (bounds) => LinearGradient(
        colors: [accent, deep],
      ).createShader(bounds),
      child: Text(
        'AL-KUTBAY',
        style: TextStyle(
          color: Colors.white,
          fontSize: fontSize,
          fontWeight: FontWeight.w800,
          letterSpacing: fontSize * 0.12,
        ),
      ),
    );
  }

  /// Large pulsing text logo used in the empty state.
  Widget _buildCenterLogo(
    GeminiLiveController controller,
    Color accent,
    Color deep,
  ) {
    final isActive = controller.isActive;
    final isConnecting = controller.state == GeminiState.connecting;

    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        double pulseVal = _pulseController.value;

        double scale = 1.0;
        double glowRadius = 12.0;
        Color glowColor = Colors.white.withValues(alpha: 0.05);

        if (isActive) {
          scale = 1.0 + (pulseVal * 0.05);
          glowRadius = 22.0 + (pulseVal * 18.0);
          glowColor = accent.withValues(alpha: 0.30 + (pulseVal * 0.15));
        } else if (isConnecting) {
          scale = 1.0 + (pulseVal * 0.03);
          glowRadius = 16.0 + (pulseVal * 10.0);
          glowColor = accent.withValues(alpha: 0.20 + (pulseVal * 0.10));
        } else {
          scale = 0.98 + (pulseVal * 0.03);
          glowRadius = 10.0 + (pulseVal * 8.0);
          glowColor = Colors.white.withValues(alpha: 0.04 + (pulseVal * 0.04));
        }

        return Transform.scale(
          scale: scale,
          child: ShaderMask(
            shaderCallback: (bounds) => LinearGradient(
              colors: [accent, deep],
            ).createShader(bounds),
            child: Text(
              'AL-KUTBAY',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 36,
                fontWeight: FontWeight.w800,
                letterSpacing: 5,
                shadows: [
                  Shadow(color: glowColor, blurRadius: glowRadius),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ── HEADER ───────────────────────────────────────────────────────────────

  Widget _buildHeader(
    BuildContext context,
    GeminiLiveController controller,
    Color accent,
  ) {
    final isConnecting = controller.state == GeminiState.connecting;
    final isActive = controller.isActive;
    final l10n = AppLocalizations.of(context)!;

    return Row(
      children: [
        // Text logo
        _buildTextLogo(accent: accent, deep: const Color(0xFF7C3AED)),
        const SizedBox(width: 12),
        // Live Status
        Expanded(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildPulseIndicator(isActive, isConnecting),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  isActive
                      ? l10n.geminiLiveActive
                      : (isConnecting ? l10n.connecting : l10n.standbyMode),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: TextStyle(
                    color: isActive
                        ? const Color(0xFF10B981)
                        : (isConnecting
                            ? accent
                            : Colors.white.withValues(alpha: 0.38)),
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.0,
                  ),
                ),
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: l10n.conversationLogs,
          icon: const Icon(Icons.article_outlined, color: Colors.white70),
          style: IconButton.styleFrom(
            backgroundColor: Colors.white.withValues(alpha: 0.05),
            padding: const EdgeInsets.all(10),
          ),
          onPressed: () async {
            final navigator = Navigator.of(context);
            await controller.stopSession();
            if (!mounted) return;
            navigator.push(
              MaterialPageRoute<void>(
                builder: (context) => ConversationLogsView(),
              ),
            );
          },
        ),
        const SizedBox(width: 8),
        // Quick Settings / Config Button
        IconButton(
          icon: const Icon(Icons.tune, color: Colors.white70),
          style: IconButton.styleFrom(
            backgroundColor: Colors.white.withValues(alpha: 0.05),
            padding: const EdgeInsets.all(10),
          ),
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) => ConfigDialog(),
            );
          },
        ),
      ],
    );
  }

  Widget _buildPulseIndicator(bool isActive, bool isConnecting) {
    final Color dotColor = isActive
        ? const Color(0xFF10B981)
        : (isConnecting
            ? const Color(0xFFA855F7)
            : Colors.white.withValues(alpha: 0.38));

    if (!isActive && !isConnecting) {
      return Container(
        width: 6,
        height: 6,
        decoration: BoxDecoration(
          color: dotColor,
          shape: BoxShape.circle,
        ),
      );
    }

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.4, end: 1.0),
      duration: const Duration(seconds: 1),
      curve: Curves.easeInOut,
      onEnd: () {},
      builder: (context, value, child) {
        return Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 12 * value,
              height: 12 * value,
              decoration: BoxDecoration(
                color: dotColor.withValues(alpha: 0.5 * (1.0 - value)),
                shape: BoxShape.circle,
              ),
            ),
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
          ],
        );
      },
    );
  }

  // ── ANSWERS AREA ─────────────────────────────────────────────────────────

  Widget _buildAnswersFrame(BuildContext context,
      GeminiLiveController controller, Color accent, Color deep) {
    final isActive = controller.isActive;
    final hasAnswers = controller.answers.isNotEmpty ||
        controller.currentAnswer.isNotEmpty;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(
          color: isActive
              ? accent.withValues(alpha: 0.3)
              : Colors.white.withValues(alpha: 0.1),
        ),
        boxShadow: [
          BoxShadow(
            color: isActive
                ? accent.withValues(alpha: 0.15)
                : deep.withValues(alpha: 0.1),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(31),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Text answers, or the idle state when there is nothing yet
            if (!hasAnswers)
              _buildEmptyState(context, controller, accent, deep)
            else
              Positioned.fill(
                child: _buildAnswersList(controller, accent),
              ),

            // Error banner (keeps the conversation visible)
            if (hasAnswers && controller.lastError != null)
              Positioned(
                left: 24,
                right: 24,
                bottom: 16,
                child: Text(
                  controller.lastError!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.redAccent,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

            // Listening badge
            if (isActive)
              Positioned(
                top: 20,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: (controller.soundDetectionEnabled &&
                              controller.isSoundDetected)
                          ? Colors.green.withValues(alpha: 0.6)
                          : accent.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        controller.soundDetectionEnabled &&
                                controller.isSoundDetected
                            ? Icons.mic
                            : Icons.mic_none,
                        color: controller.soundDetectionEnabled &&
                                controller.isSoundDetected
                            ? Colors.green
                            : accent,
                        size: 12,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        controller.soundDetectionEnabled &&
                                controller.isSoundDetected
                            ? 'SOUND DETECTED'
                            : 'LISTENING',
                        style: TextStyle(
                          color: controller.soundDetectionEnabled &&
                                  controller.isSoundDetected
                              ? Colors.green
                              : accent,
                          fontSize: 9,
                          letterSpacing: 1.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context,
      GeminiLiveController controller, Color accent, Color deep) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildCenterLogo(controller, accent, deep),
          const SizedBox(height: 36),
          _buildStatusText(context, controller, accent),
        ],
      ),
    );
  }

  Widget _buildAnswersList(GeminiLiveController controller, Color accent) {
    final answers = controller.answers;
    final pending = controller.currentAnswer;
    final itemCount = answers.length + (pending.isNotEmpty ? 1 : 0);

    // reverse: true → item 0 is pinned to the bottom, so the answer being
    // transcribed (index 0) streams in at the bottom like live captions.
    return ListView.builder(
      reverse: true,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 56),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        if (index == 0 && pending.isNotEmpty) {
          return _buildAnswerBubble(pending, accent, isStreaming: true);
        }
        final answerIndex = index - (pending.isNotEmpty ? 1 : 0);
        final answer = answers[answers.length - 1 - answerIndex];
        return _buildAnswerBubble(answer, accent);
      },
    );
  }

  Widget _buildAnswerBubble(String text, Color accent,
      {bool isStreaming = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: accent.withValues(alpha: isStreaming ? 0.45 : 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.auto_awesome, size: 12, color: accent),
              const SizedBox(width: 6),
              Text(
                'AL-KUTBAY',
                style: TextStyle(
                  color: accent,
                  fontSize: 9,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (isStreaming)
                AnimatedBuilder(
                  animation: _pulseController,
                  builder: (context, child) {
                    return Container(
                      width: 5,
                      height: 5,
                      margin: const EdgeInsets.only(left: 6),
                      decoration: BoxDecoration(
                        color: accent.withValues(
                          alpha: 0.3 + (0.7 * _pulseController.value),
                        ),
                        shape: BoxShape.circle,
                      ),
                    );
                  },
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusText(
      BuildContext context, GeminiLiveController controller, Color accent) {
    final isActive = controller.isActive;
    final isConnecting = controller.state == GeminiState.connecting;
    final l10n = AppLocalizations.of(context)!;

    if (controller.lastError != null) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Text(
          controller.lastError!,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.redAccent,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    }

    if (isConnecting) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l10n.establishingConnection,
            style: TextStyle(
              color: accent,
              fontSize: 11,
              letterSpacing: 2,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.connectingToGemini,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.5),
              fontSize: 12,
            ),
          ),
        ],
      );
    }

    if (isActive) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l10n.geminiLiveOn,
            style: TextStyle(
              color: Color(0xFF10B981),
              fontSize: 13,
              letterSpacing: 3,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.sayHello,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.6),
              fontSize: 13,
            ),
          ),
        ],
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          l10n.tapToInitialize,
          style: TextStyle(
            color: Colors.white,
            fontSize: 13,
            letterSpacing: 4,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.startRealtime,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.4),
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  // ── FOOTER ───────────────────────────────────────────────────────────────

  Widget _buildFooter(
      BuildContext context, GeminiLiveController controller, Color accent) {
    final isActive = controller.isActive;
    final isConnecting = controller.state == GeminiState.connecting;

    return Padding(
      padding: const EdgeInsets.only(bottom: 40),
      child: Column(
        children: [
          _buildVoiceButton(
            controller: controller,
            accent: accent,
            size: 76.0,
            isActive: isActive,
            isConnecting: isConnecting,
          ),
          const SizedBox(height: 32),
          Container(
            width: 280,
            height: 2,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  isActive ? accent : Colors.white.withValues(alpha: 0.1),
                  Colors.transparent,
                ],
              ),
              boxShadow: isActive
                  ? [
                      BoxShadow(
                          color: accent.withValues(alpha: 0.8), blurRadius: 12)
                    ]
                  : [],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSquareButton({
    required IconData icon,
    required String label,
    required Color color,
    required Color iconColor,
    VoidCallback? onTap,
    VoidCallback? onLongPress,
    Color borderColor = Colors.transparent,
    double size = 80,
  }) {
    final iconSize = (size * 0.35).clamp(20.0, 28.0);
    final labelFontSize = (size * 0.125).clamp(8.0, 10.0);
    final labelSpacing = (size * 0.10).clamp(4.0, 8.0);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      onLongPress: onLongPress,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: borderColor, width: 1.5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: iconColor, size: iconSize),
            SizedBox(height: labelSpacing),
            Text(
              label,
              style: TextStyle(
                color: iconColor,
                fontSize: labelFontSize,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.0,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVoiceButton({
    required GeminiLiveController controller,
    required Color accent,
    required double size,
    required bool isActive,
    required bool isConnecting,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final IconData icon;
    final String label;
    final Color color;
    final Color iconColor;
    final Color borderColor;

    if (isActive) {
      icon = Icons.mic;
      label = l10n.stop.toUpperCase();
      color = const Color(0xFF10B981).withValues(alpha: 0.15);
      iconColor = const Color(0xFF10B981);
      borderColor = const Color(0xFF10B981).withValues(alpha: 0.5);
    } else if (isConnecting) {
      icon = Icons.graphic_eq;
      label = l10n.connectBtn;
      color = accent.withValues(alpha: 0.15);
      iconColor = accent;
      borderColor = accent.withValues(alpha: 0.5);
    } else {
      icon = Icons.mic_off;
      label = l10n.listenBtn;
      color = Colors.white.withValues(alpha: 0.05);
      iconColor = Colors.white.withValues(alpha: 0.6);
      borderColor = Colors.transparent;
    }

    return _buildSquareButton(
      icon: icon,
      label: label,
      color: color,
      iconColor: iconColor,
      borderColor: borderColor,
      size: size,
      onTap: () => _toggleSession(controller),
    );
  }
}
