import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:civiloop/core/app_state.dart';
import 'package:civiloop/core/models/models.dart';
import 'package:civiloop/services/services.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await DatabaseService.instance.clearAll();
  });

  test('offline civic problem suggestions classify the description', () async {
    final guess = await AiProblemDetector(
      config: const ServiceConfig(),
    ).identifyFromPhoto(keyword: 'blocked drain', categoryHint: null);
    expect(guess.category, ProblemCategory.blockedDrains);
    expect(guess.isLive, isFalse);
  });

  test(
    'offline waste classifier uses description rather than random type',
    () async {
      final scanner = WasteScanner(config: const ServiceConfig());
      final plastic = await scanner.scan(keyword: 'plastic water bottle');
      final organic = await scanner.scan(keyword: 'vegetable peels');
      expect(plastic.type, 'Plastic');
      expect(plastic.isLive, isFalse);
      expect(organic.type, 'Organic');
      expect(organic.compostable, isTrue);
    },
  );

  test('quests must meet the target and cannot pay twice', () async {
    final quests = QuestService();
    final q = (await quests.getTodaysQuests()).first;
    expect(await quests.completeQuest(q.id), isNull);
    expect(
      await quests.recordProgress(q.id, amount: q.target, token: 'activity'),
      isTrue,
    );
    expect(
      await quests.recordProgress(q.id, amount: q.target, token: 'activity'),
      isFalse,
    );
    final rewards = await quests.completeQuest(q.id);
    expect(rewards, isNotNull);
    expect(await quests.isQuestDone(q.id), isTrue);
    expect(await quests.completeQuest(q.id), isNull);
    expect(await quests.completeQuest('not-a-real-quest'), isNull);
  });

  test(
    'awarded civic points and XP update app state and local progress',
    () async {
      final app = AppState(initialPoints: 100, initialXp: 10);
      await app.awardPoints(20, xpEarned: 50);
      expect(app.user.points, 120);
      expect(app.xp, 60);
      expect(
        (await DatabaseService.instance.getJson('civic_progress'))?['points'],
        120,
      );
      expect(
        (await DatabaseService.instance.getJson('civic_progress'))?['xp'],
        60,
      );
      app.dispose();
    },
  );

  test('impact counters increment after app activities', () async {
    final impact = ImpactService(config: const ServiceConfig());
    final before = await impact.getStats();
    await impact.recordReport();
    await impact.recordScan();
    final after = await impact.getStats();
    expect(after.reports, before.reports + 1);
    expect(after.wasteScans, before.wasteScans + 1);
  });
}
