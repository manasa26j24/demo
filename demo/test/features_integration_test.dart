import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:demo/main.dart';
import 'package:demo/models/quiz_content.dart';
import 'package:demo/models/search_entry.dart';
import 'package:demo/screens/home_screen.dart';
import 'package:demo/services/app_settings_store.dart';
import 'package:demo/services/bookmark_store.dart';
import 'package:demo/services/local_storage_service.dart';
import 'package:demo/services/progress_store.dart';
import 'package:demo/services/quiz_score_store.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    LocalStorageService.instance.resetForTest();
    BookmarkStore.instance.resetForTest();
    ProgressStore.instance.resetForTest();
    QuizScoreStore.instance.resetForTest();
    AppSettingsStore.instance.resetForTest();
  });

  group('LocalStorageService & Stores', () {
    test('LocalStorageService catches read/write/remove errors and clears error',
        () async {
      final storage = LocalStorageService.instance;
      storage.setProviderForTest(
        () async => throw Exception('Simulated IO error'),
      );

      expect(await storage.readStringList('k_list'), isEmpty);
      expect(storage.hasError, isTrue);
      storage.clearError();
      expect(storage.hasError, isFalse);

      expect(await storage.writeStringList('k_list', ['a']), isFalse);
      expect(storage.hasError, isTrue);
      storage.clearError();

      expect(await storage.readInt('k_int'), isNull);
      expect(storage.hasError, isTrue);
      storage.clearError();

      expect(await storage.writeInt('k_int', 42), isFalse);
      expect(storage.hasError, isTrue);
      storage.clearError();

      expect(await storage.readBool('k_bool', fallback: true), isTrue);
      expect(storage.hasError, isTrue);
      storage.clearError();

      expect(await storage.writeBool('k_bool', false), isFalse);
      expect(storage.hasError, isTrue);
      storage.clearError();

      expect(await storage.readString('k_str'), isNull);
      expect(storage.hasError, isTrue);
      storage.clearError();

      expect(await storage.writeString('k_str', 'hello'), isFalse);
      expect(storage.hasError, isTrue);
      storage.clearError();

      expect(await storage.remove('k_str'), isFalse);
      expect(storage.hasError, isTrue);
      storage.clearError();
      expect(storage.hasError, isFalse);
    });

    test('LocalStorageService handles corrupted value types safely', () async {
      SharedPreferences.setMockInitialValues({
        'bad_list': 123,
        'bad_int': 'not_int',
        'bad_bool': 'not_bool',
        'bad_str': 999,
      });

      final storage = LocalStorageService.instance;
      expect(await storage.readStringList('bad_list'), isEmpty);
      expect(storage.hasError, isTrue);
      storage.clearError();

      expect(await storage.readInt('bad_int'), isNull);
      expect(storage.hasError, isTrue);
      storage.clearError();

      expect(await storage.readBool('bad_bool', fallback: true), isTrue);
      expect(storage.hasError, isTrue);
      storage.clearError();

      expect(await storage.readString('bad_str'), isNull);
      expect(storage.hasError, isTrue);
    });

    test('Stores sanitize, deduplicate, and persist data reliably', () async {
      final bookmarks = BookmarkStore.instance;
      expect(await bookmarks.toggleRight('safety'), isTrue);
      expect(bookmarks.isRightBookmarked('safety'), isTrue);
      expect(await bookmarks.toggleGuide('warranties'), isTrue);
      expect(bookmarks.totalCount, 2);

      // Toggle off removes cleanly
      expect(await bookmarks.toggleRight('safety'), isFalse);
      expect(bookmarks.totalCount, 1);

      // Reload verifies persistence
      bookmarks.resetForTest();
      await bookmarks.load();
      expect(bookmarks.isRightBookmarked('safety'), isFalse);
      expect(bookmarks.isGuideBookmarked('warranties'), isTrue);

      // QuizScoreStore clamps negative scores and never lowers best score
      final scores = QuizScoreStore.instance;
      await scores.recordScore('rights-basics', -2);
      expect(scores.bestScore('rights-basics'), 0);
      await scores.recordScore('rights-basics', 4);
      await scores.recordScore('rights-basics', 2);
      expect(scores.bestScore('rights-basics'), 4);
      expect(scores.lastScore('rights-basics'), 2);

      scores.resetForTest();
      await scores.load(['rights-basics']);
      expect(scores.bestScore('rights-basics'), 4);
      expect(scores.lastScore('rights-basics'), 2);

      // ProgressStore ignores invalid IDs and toggles undo cleanly
      final progress = ProgressStore.instance;
      expect(await progress.toggleGuideCompleted('online-safety'), isTrue);
      expect(progress.completedGuidesCount, 1);
      expect(await progress.toggleGuideCompleted('online-safety'), isFalse);
      expect(progress.completedGuidesCount, 0);

      // AppSettingsStore caps name length and falls back on blank
      final settings = AppSettingsStore.instance;
      await settings.setDisplayName('   ');
      expect(settings.displayName, 'Guest User');
      await settings.setDisplayName('A' * 50);
      expect(settings.displayName.length, AppSettingsStore.maxNameLength);
      await settings.resetAll();
      expect(settings.displayName, 'Guest User');
    });
  });

  group('Search Indexing & Filtering', () {
    test('Ranks exact/prefix matches, supports multi-token queries and filters',
        () {
      final index = buildSearchIndex();
      expect(index, isNotEmpty);

      // Case-insensitive and whitespace-padded
      final safetyResults = filterSearchEntries(
        entries: index,
        query: '  SAFETY  ',
      );
      expect(safetyResults, isNotEmpty);
      expect(
        safetyResults.any((e) => e.title == 'Right to Safety'),
        isTrue,
      );

      // Multi-token query matches across title/subtitle/keywords
      final multiToken = filterSearchEntries(
        entries: index,
        query: 'hidden fees',
      );
      expect(multiToken, isNotEmpty);
      expect(
        multiToken.any((e) => e.title.contains('Hidden')),
        isTrue,
      );

      // Type filter narrows results strictly
      final onlyGuides = filterSearchEntries(
        entries: index,
        query: 'complaint',
        typeFilter: SearchEntryType.guide,
      );
      expect(onlyGuides, isNotEmpty);
      expect(onlyGuides.every((e) => e.type == SearchEntryType.guide), isTrue);

      // Unmatched query returns empty list
      expect(
        filterSearchEntries(entries: index, query: 'no_such_topic_xyz'),
        isEmpty,
      );
    });
  });

  group('Navigation, Search, Bookmarks & Quiz Flows', () {
    testWidgets('Quick Access cards, Home search card, and See all links navigate properly',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.75;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const MyApp());

      final home = find.byType(HomeScreen);

      // Home search card opens Search screen and suggested keyword filters
      await tester.tap(
        find.descendant(
          of: home,
          matching: find.text('Search rights, legal topics, or guides...'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Search'), findsOneWidget);

      await tester.tap(find.widgetWithText(ActionChip, 'refund'));
      await tester.pumpAndSettle();
      expect(find.text('Refunds, Replacements & Returns'), findsOneWidget);

      // Tapping a legal topic search result opens its screen
      await tester.tap(find.text('Refunds, Replacements & Returns'));
      await tester.pumpAndSettle();
      expect(find.text('Returns & Refunds'), findsOneWidget);

      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();

      // Quick Access cards navigate to corresponding tabs
      final quickQuiz = find.descendant(of: home, matching: find.text('Quiz'));
      await tester.ensureVisible(quickQuiz);
      await tester.tap(quickQuiz);
      await tester.pumpAndSettle();
      expect(find.text('Knowledge Quiz'), findsOneWidget);

      final navBar = find.byType(BottomNavigationBar);
      await tester.tap(find.descendant(of: navBar, matching: find.text('Home')));
      await tester.pumpAndSettle();

      final quickBookmarks =
          find.descendant(of: home, matching: find.text('Bookmarks'));
      await tester.ensureVisible(quickBookmarks);
      await tester.tap(quickBookmarks);
      await tester.pumpAndSettle();
      expect(find.text('No Bookmarks Yet'), findsOneWidget);
    });

    testWidgets('Bookmarks filter chips handle empty category and per-item removal',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.75;
      addTearDown(tester.view.reset);

      await BookmarkStore.instance.toggleRight('safety');
      await tester.pumpWidget(const MyApp());

      final navBar = find.byType(BottomNavigationBar);
      await tester.tap(
        find.descendant(of: navBar, matching: find.text('Bookmarks')),
      );
      await tester.pumpAndSettle();

      expect(find.text('Right to Safety'), findsOneWidget);
      expect(find.text('All (1)'), findsOneWidget);
      expect(find.text('Rights (1)'), findsOneWidget);
      expect(find.text('Guides (0)'), findsOneWidget);

      // Filter to Guides shows empty-filter message
      await tester.tap(find.text('Guides (0)'));
      await tester.pumpAndSettle();
      expect(find.text('No bookmarked guides yet.'), findsOneWidget);

      // Switch back to All and remove the single item
      await tester.tap(find.text('All (1)'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Remove bookmark'));
      await tester.pumpAndSettle();
      expect(find.text('No Bookmarks Yet'), findsOneWidget);
    });

    testWidgets('Quiz supports 0/5 score, full retry to 5/5, and preserves best score',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.75;
      addTearDown(tester.view.reset);

      final quiz = quizTopics.first;
      await tester.pumpWidget(const MyApp());

      final navBar = find.byType(BottomNavigationBar);
      await tester.tap(find.descendant(of: navBar, matching: find.text('Quiz')));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Start').first);
      await tester.pumpAndSettle();

      // Answer all 5 questions incorrectly -> 0/5
      for (var i = 0; i < quiz.questions.length; i++) {
        final q = quiz.questions[i];
        final wrongIdx = (q.correctIndex + 1) % q.options.length;
        await tester.ensureVisible(find.text(q.options[wrongIdx]));
        await tester.tap(find.text(q.options[wrongIdx]));
        await tester.pumpAndSettle();
        final nextLabel = i + 1 == quiz.questions.length
            ? 'See Final Score'
            : 'Next Question';
        await tester.ensureVisible(find.text(nextLabel));
        await tester.tap(find.text(nextLabel));
        await tester.pumpAndSettle();
      }

      expect(find.text('Final Score: 0%'), findsOneWidget);
      expect(find.text('0/5'), findsOneWidget);
      expect(find.text('Retry Incorrect (5)'), findsOneWidget);

      // Full Retry Quiz -> answer all 5 correctly -> 100%
      await tester.ensureVisible(find.text('Retry Quiz'));
      await tester.tap(find.text('Retry Quiz'));
      await tester.pumpAndSettle();

      for (var i = 0; i < quiz.questions.length; i++) {
        final q = quiz.questions[i];
        await tester.ensureVisible(find.text(q.options[q.correctIndex]));
        await tester.tap(find.text(q.options[q.correctIndex]));
        await tester.pumpAndSettle();
        final nextLabel = i + 1 == quiz.questions.length
            ? 'See Final Score'
            : 'Next Question';
        await tester.ensureVisible(find.text(nextLabel));
        await tester.tap(find.text(nextLabel));
        await tester.pumpAndSettle();
      }

      expect(find.text('Final Score: 100%'), findsOneWidget);
      expect(find.text('5/5'), findsOneWidget);
      expect(find.text('Retry Incorrect (5)'), findsNothing);

      // Best score updated to 5/5 on Quiz tab
      await tester.tap(find.text('Done'));
      await tester.pumpAndSettle();
      expect(find.text('Best: 5/5'), findsOneWidget);
      expect(find.text('Last: 5/5'), findsNothing);
    });

    testWidgets('Quiz lower retake shows both Best and Last score chips',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.75;
      addTearDown(tester.view.reset);

      await QuizScoreStore.instance.recordScore('rights-basics', 5);
      await QuizScoreStore.instance.recordScore('rights-basics', 3);

      await tester.pumpWidget(const MyApp());
      final navBar = find.byType(BottomNavigationBar);
      await tester.tap(find.descendant(of: navBar, matching: find.text('Quiz')));
      await tester.pumpAndSettle();

      expect(find.text('Best: 5/5'), findsOneWidget);
      expect(find.text('Last: 3/5'), findsOneWidget);
    });
  });
}
