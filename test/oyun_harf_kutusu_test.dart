import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_harf_kutusu/oyun_harf_kutusu.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(harfKutusuConfig.title.length, 33);
    expect(harfKutusuConfig.tagline.length, 33);
    for (final s in harfKutusuConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(harfKutusuConfig.gameId, harfKutusuId);
    expect(harfKutusuRules.gameId, harfKutusuId);
    expect(harfKutusuRules.levelCount, 100000);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    final planner = LevelPlanner(gameId: harfKutusuId, optionalMechanics: harfKutusuRules.optionalMechanics);
    for (final l in ['tr', 'en', 'ar', 'ja', 'zh']) {
      harfKutusuRules.lang = l;
      for (final lv in [1, 77, 1500, 33333, 99999]) {
        expect(harfKutusuRules.build(planner.spec(lv)).validation.ok, isTrue, reason: '$l bölüm $lv');
      }
    }
  });
}
