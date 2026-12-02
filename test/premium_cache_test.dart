import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ai_agent_al_kutbay/services/premium_cache.dart';

void main() {
  test('ensureInstallationTime stores the first-open timestamp once', () async {
    SharedPreferences.setMockInitialValues({});
    final cache = PremiumCache();
    await cache.initialize();

    final firstOpen = DateTime(2026, 6, 20, 10);
    final laterOpen = DateTime(2026, 6, 21, 10);

    final storedFirst = await cache.ensureInstallationTime(now: firstOpen);
    final storedAgain = await cache.ensureInstallationTime(now: laterOpen);

    expect(storedFirst, firstOpen);
    expect(storedAgain, firstOpen);
    expect(cache.getInstallationTime(), firstOpen);
  });

  test('grace period is active before 3 days and expired at 3 days', () async {
    SharedPreferences.setMockInitialValues({});
    final cache = PremiumCache();
    await cache.initialize();

    final firstOpen = DateTime(2026, 6, 20, 10);
    await cache.ensureInstallationTime(now: firstOpen);

    expect(
      cache.isGracePeriodActive(
        now: firstOpen.add(const Duration(days: 2, hours: 23)),
      ),
      isTrue,
    );
    expect(
      cache.isGracePeriodActive(
        now: firstOpen.add(const Duration(days: 3)),
      ),
      isFalse,
    );
  });
}
