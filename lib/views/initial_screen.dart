import 'package:flutter/material.dart';
import 'home_view.dart';

/// InitialScreen: The first screen shown on app startup.
///
/// Lifecycle:
/// 1. Show splash/loading screen (0.5-1s to feel intentional, not flickery)
/// 2. Route to HomeView directly
class InitialScreen extends StatefulWidget {
  /// Splash duration to avoid flicker and feel intentional.
  final Duration minimumSplashDuration;

  const InitialScreen({
    super.key,
    this.minimumSplashDuration = const Duration(milliseconds: 800),
  });

  @override
  State<InitialScreen> createState() => _InitialScreenState();
}

class _InitialScreenState extends State<InitialScreen> {
  late Future<void> _initFuture;

  @override
  void initState() {
    super.initState();
    // Start initialization sequence
    _initFuture = _initialize();
  }

  /// Initialize: simply wait for minimum splash duration.
  Future<void> _initialize() async {
    await Future.delayed(widget.minimumSplashDuration);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<void>(
        future: _initFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            // Still loading or error
            return _buildSplashScreen();
          }

          // Initialization complete, route to main app
          return _buildMainApp();
        },
      ),
    );
  }

  /// Build the splash/loading screen.
  Widget _buildSplashScreen() {
    return Container(
      color: Colors.white,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // App image logo
            Image.asset(
              'assets/ai-agent-al-kutbay.webp',
              height: 300,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 24),
            const Text(
              'Loading...',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: 40,
              height: 40,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(
                  Colors.blue.shade700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build the main app.
  Widget _buildMainApp() {
    return const HomeView();
  }
}
