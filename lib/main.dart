import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'controllers/app_locale_controller.dart';
import 'controllers/gemini_live_controller.dart';
import 'l10n/app_localizations.dart';
import 'views/initial_screen.dart';

void main() async {
  debugPrint("AI Agent: Starting application...");
  WidgetsFlutterBinding.ensureInitialized();
  debugPrint("AI Agent: Widgets initialized.");

  final appLocaleController = AppLocaleController();
  await appLocaleController.load();

  debugPrint("AI Agent: Running app...");
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: appLocaleController),
        ChangeNotifierProvider(create: (_) => GeminiLiveController()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint("AI Agent: App build");
    final appLocaleController = context.watch<AppLocaleController?>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Al-kutbay',
      locale: appLocaleController?.locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      themeMode: ThemeMode.dark,
      theme: ThemeData(
        brightness: Brightness.dark,
        textTheme: ThemeData(brightness: Brightness.dark).textTheme.apply(
              fontFamily: 'SpaceGrotesk',
            ),
        colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFA855F7), brightness: Brightness.dark),
        useMaterial3: true,
      ),
      home: const InitialScreen(),
    );
  }
}
