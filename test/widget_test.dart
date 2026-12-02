// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ai_agent_al_kutbay/main.dart';
import 'package:ai_agent_al_kutbay/controllers/gemini_live_controller.dart';


void main() {
  testWidgets('App builds with required providers',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.binding.setSurfaceSize(const Size(1200, 2000));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(1200, 2000),
          textScaler: TextScaler.linear(0.9),
        ),
        child: MultiProvider(
          providers: [
            ChangeNotifierProvider(
              create: (_) => GeminiLiveController(),
            ),
          ],
          child: const MyApp(),
        ),
      ),
    );

    // Basic smoke test: app should build without provider errors.
    await tester.pump(const Duration(milliseconds: 800));
    expect(find.byType(MyApp), findsOneWidget);
  });
}
