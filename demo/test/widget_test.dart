import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:demo/main.dart';
import 'package:demo/models/quiz_content.dart';
import 'package:demo/models/search_entry.dart';
import 'package:demo/screens/bootstrap_screen.dart';
import 'package:demo/screens/home_screen.dart';
import 'package:demo/screens/rights_screen.dart';
import 'package:demo/screens/search_screen.dart';
import 'package:demo/services/app_settings_store.dart';
import 'package:demo/services/bookmark_store.dart';
import 'package:demo/services/local_storage_service.dart';
import 'package:demo/services/progress_store.dart';
import 'package:demo/services/quiz_score_store.dart';
import 'package:demo/theme/app_theme.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    LocalStorageService.instance.resetForTest();
    BookmarkStore.instance.resetForTest();
    ProgressStore.instance.resetForTest();
    QuizScoreStore.instance.resetForTest();
    AppSettingsStore.instance.resetForTest();
  });
  testWidgets('Applies emerald green, white, and light grey theme',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.theme?.colorScheme.primary, AppColors.emerald);
    expect(materialApp.theme?.colorScheme.surface, AppColors.white);
    expect(materialApp.theme?.scaffoldBackgroundColor, AppColors.background);
  });

  testWidgets('Home screen displays popular consumer rights, guides, and quick access',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());

    final home = find.byType(HomeScreen);
    expect(find.descendant(of: home, matching: find.text('Hello! Know Your Consumer Rights')), findsOneWidget);
    expect(find.descendant(of: home, matching: find.text('Quick Access')), findsOneWidget);
    expect(find.descendant(of: home, matching: find.text('Categories')), findsOneWidget);
    expect(find.descendant(of: home, matching: find.text('Product Purchase')), findsOneWidget);
    expect(find.descendant(of: home, matching: find.text('Online Shopping')), findsOneWidget);
    expect(find.descendant(of: home, matching: find.text('Services')), findsOneWidget);
    expect(find.descendant(of: home, matching: find.text('Popular Consumer Rights')), findsOneWidget);
    expect(find.descendant(of: home, matching: find.text('Right to Safety')), findsOneWidget);
    expect(find.descendant(of: home, matching: find.text('Right to Redressal')), findsOneWidget);
    expect(find.descendant(of: home, matching: find.text('Useful Guides')), findsOneWidget);
    expect(find.descendant(of: home, matching: find.text('Returning Defective Products')), findsOneWidget);
    expect(find.descendant(of: home, matching: find.text('Consumer Tip')), findsOneWidget);

    await tester.tap(find.text('Explore Rights'));
    await tester.pumpAndSettle();
    expect(find.text('Know Your Rights'), findsOneWidget);
  });

  testWidgets('Rights screen displays categories with icons and detail sheet',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());

    final navBar = find.byType(BottomNavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Rights')));
    await tester.pumpAndSettle();

    final rights = find.byType(RightsScreen);
    expect(find.descendant(of: rights, matching: find.text('Product Purchase')), findsOneWidget);
    expect(find.descendant(of: rights, matching: find.text('Online Shopping')), findsOneWidget);
    expect(find.descendant(of: rights, matching: find.text('Services')), findsOneWidget);
    expect(find.descendant(of: rights, matching: find.byIcon(Icons.shopping_bag_outlined)), findsOneWidget);
    expect(find.descendant(of: rights, matching: find.byIcon(Icons.local_shipping_outlined)), findsOneWidget);
    expect(find.descendant(of: rights, matching: find.byIcon(Icons.handyman_outlined)), findsOneWidget);

    await tester.tap(find.descendant(of: rights, matching: find.text('Online Shopping')));
    await tester.pumpAndSettle();
    expect(find.text('Key Protections'), findsOneWidget);

    await tester.tap(find.text('Got it'));
    await tester.pumpAndSettle();
    expect(find.text('Key Protections'), findsNothing);
  });

  testWidgets('Rights explanation screen shows meaning, importance, real-life example, and practical applications',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());

    final navBar = find.byType(BottomNavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Rights')));
    await tester.pumpAndSettle();

    final rights = find.byType(RightsScreen);
    expect(find.descendant(of: rights, matching: find.text('Right to Safety')), findsWidgets);
    expect(find.descendant(of: rights, matching: find.text('Right to Information')), findsWidgets);
    expect(find.descendant(of: rights, matching: find.text('Right to Choose')), findsWidgets);
    expect(find.descendant(of: rights, matching: find.text('Right to Be Heard')), findsWidgets);
    expect(find.descendant(of: rights, matching: find.text('Right to Redressal')), findsWidgets);
    expect(find.descendant(of: rights, matching: find.text('Right to Consumer Education')), findsWidgets);

    final safetyCard =
        find.descendant(of: rights, matching: find.text('Right to Safety')).first;
    await tester.ensureVisible(safetyCard);
    await tester.tap(safetyCard);
    await tester.pumpAndSettle();

    expect(find.text('Meaning'), findsOneWidget);
    expect(find.text('Why It Matters'), findsOneWidget);
    expect(find.text('Real-Life Example'), findsOneWidget);
    expect(find.text('Practical Applications'), findsOneWidget);
    expect(find.textContaining('electric kettle'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Know Your Rights'), findsOneWidget);
  });

  testWidgets('Home popular right card opens detailed explanation screen',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());

    final home = find.byType(HomeScreen);
    await tester.ensureVisible(
      find.descendant(of: home, matching: find.text('Right to Redressal')),
    );
    await tester.tap(find.descendant(of: home, matching: find.text('Right to Redressal')));
    await tester.pumpAndSettle();

    expect(find.text('Meaning'), findsOneWidget);
    expect(find.text('Real-Life Example'), findsOneWidget);
    expect(find.textContaining('shoes online'), findsOneWidget);
  });

  testWidgets('Real-life examples filter by category and open steps sheet',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());

    final navBar = find.byType(BottomNavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Rights')));
    await tester.pumpAndSettle();

    final rights = find.byType(RightsScreen);
    expect(find.descendant(of: rights, matching: find.text('Real-Life Examples')), findsOneWidget);
    expect(find.descendant(of: rights, matching: find.text('Overheating Phone Charger')), findsOneWidget);
    expect(find.descendant(of: rights, matching: find.text('Charged Twice at Checkout')), findsOneWidget);
    expect(find.descendant(of: rights, matching: find.text('Delayed or Undelivered Online Order')), findsOneWidget);

    await tester.ensureVisible(
      find.descendant(of: rights, matching: find.widgetWithText(ChoiceChip, 'Billing Errors')),
    );
    await tester.tap(
      find.descendant(of: rights, matching: find.widgetWithText(ChoiceChip, 'Billing Errors')),
    );
    await tester.pumpAndSettle();

    expect(find.descendant(of: rights, matching: find.text('Charged Twice at Checkout')), findsOneWidget);
    expect(find.descendant(of: rights, matching: find.text('Unexpected Fees on a Bill')), findsOneWidget);
    expect(find.descendant(of: rights, matching: find.text('Overheating Phone Charger')), findsNothing);

    await tester.ensureVisible(
      find.descendant(of: rights, matching: find.text('Charged Twice at Checkout')),
    );
    await tester.tap(
      find.descendant(of: rights, matching: find.text('Charged Twice at Checkout')),
    );
    await tester.pumpAndSettle();

    expect(find.text('What You Should Do'), findsOneWidget);
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    expect(find.text('What You Should Do'), findsNothing);
  });

  testWidgets('Consumer responsibilities show bills, labels, return policy, and checklist sheet',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());

    final navBar = find.byType(BottomNavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Rights')));
    await tester.pumpAndSettle();

    final rights = find.byType(RightsScreen);
    expect(find.descendant(of: rights, matching: find.text('Consumer Responsibilities')), findsOneWidget);
    expect(find.descendant(of: rights, matching: find.text('Check Bills & Receipts')), findsOneWidget);
    expect(find.descendant(of: rights, matching: find.text('Read Product Labels')), findsOneWidget);
    expect(find.descendant(of: rights, matching: find.text('Return Policy Awareness')), findsOneWidget);

    final returnCard =
        find.descendant(of: rights, matching: find.text('Return Policy Awareness'));
    await tester.ensureVisible(returnCard);
    await tester.tap(returnCard);
    await tester.pumpAndSettle();

    expect(find.text('Quick Checklist'), findsOneWidget);
    expect(find.text('Simple Example'), findsOneWidget);
    expect(find.textContaining('7-day exchange'), findsWidgets);

    await tester.tap(find.text('Got it'));
    await tester.pumpAndSettle();
    expect(find.text('Quick Checklist'), findsNothing);
  });

  testWidgets('Complaint guide shows step-by-step instructions and interactive checklist',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());

    final navBar = find.byType(BottomNavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Guides')));
    await tester.pumpAndSettle();

    expect(find.text('How to Raise a Consumer Complaint'), findsOneWidget);
    await tester.tap(find.text('Open Guide'));
    await tester.pumpAndSettle();

    expect(find.text('Step 1: Collect Bills & Receipts'), findsOneWidget);
    expect(find.text('Step 2: Gather Clear Evidence'), findsOneWidget);
    expect(find.text('Step 4: Contact the Seller in Writing'), findsOneWidget);
    expect(find.text('0 of 5 ready'), findsOneWidget);

    final firstCheckbox = find.byType(CheckboxListTile).first;
    await tester.ensureVisible(firstCheckbox);
    await tester.tap(firstCheckbox);
    await tester.pumpAndSettle();

    expect(find.text('1 of 5 ready'), findsOneWidget);
  });

  testWidgets('Online shopping safety screen covers sellers, offers, digital payments, and checklist',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());

    final navBar = find.byType(BottomNavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Guides')));
    await tester.pumpAndSettle();

    final safetyCard = find.text('Safe Online Shopping & Digital Payments');
    await tester.ensureVisible(safetyCard);
    await tester.tap(safetyCard);
    await tester.pumpAndSettle();

    expect(find.text('Safe Online Shopping'), findsOneWidget);
    expect(find.text('Spotting Suspicious Sellers'), findsOneWidget);
    expect(find.text('Recognizing Misleading Offers'), findsOneWidget);
    expect(find.text('Digital Payment Protection'), findsOneWidget);
    expect(find.text('0 of 5 checked'), findsOneWidget);

    final firstCheckbox = find.byType(CheckboxListTile).first;
    await tester.ensureVisible(firstCheckbox);
    await tester.tap(firstCheckbox);
    await tester.pumpAndSettle();

    expect(find.text('1 of 5 checked'), findsOneWidget);
  });

  testWidgets('Return policy screen explains returns, replacements, refunds, and disclaimer',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());

    final navBar = find.byType(BottomNavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Guides')));
    await tester.pumpAndSettle();

    final policyCard = find.text('Refunds, Replacements & Returns');
    await tester.ensureVisible(policyCard);
    await tester.tap(policyCard);
    await tester.pumpAndSettle();

    expect(find.text('Important Note'), findsOneWidget);
    expect(find.textContaining('applicable consumer protection laws'), findsOneWidget);
    expect(find.textContaining('stated terms and conditions'), findsOneWidget);
    expect(find.text('Returns'), findsWidgets);
    expect(find.text('Replacements'), findsWidgets);
    expect(find.text('Refunds'), findsWidgets);
    expect(find.text('0 of 4 ready'), findsOneWidget);

    final firstCheckbox = find.byType(CheckboxListTile).first;
    await tester.ensureVisible(firstCheckbox);
    await tester.tap(firstCheckbox);
    await tester.pumpAndSettle();

    expect(find.text('1 of 4 ready'), findsOneWidget);
  });

  testWidgets('Warranty guide explains warranties, periods, proof of purchase, and claims',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());

    final navBar = find.byType(BottomNavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Guides')));
    await tester.pumpAndSettle();

    final warrantyCard = find.text('Product Warranties & Claims');
    await tester.ensureVisible(warrantyCard);
    await tester.tap(warrantyCard);
    await tester.pumpAndSettle();

    expect(find.text('What Is a Product Warranty?'), findsOneWidget);
    expect(find.text('Warranty Periods'), findsOneWidget);
    expect(find.text('Proof of Purchase'), findsOneWidget);
    expect(find.text('Real-Life Warranty Claim Example'), findsOneWidget);
    expect(find.text('Step 1: Check Coverage & Period'), findsOneWidget);
    expect(find.text('0 of 4 ready'), findsOneWidget);

    final firstCheckbox = find.byType(CheckboxListTile).first;
    await tester.ensureVisible(firstCheckbox);
    await tester.tap(firstCheckbox);
    await tester.pumpAndSettle();

    expect(find.text('1 of 4 ready'), findsOneWidget);
  });

  testWidgets('Advertising guide explains false ads, misleading claims, hidden charges, and reporting',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());

    final navBar = find.byType(BottomNavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Guides')));
    await tester.pumpAndSettle();

    final adsCard = find.text('False Ads & Hidden Charges');
    await tester.ensureVisible(adsCard);
    await tester.tap(adsCard);
    await tester.pumpAndSettle();

    expect(find.text('False Advertising'), findsOneWidget);
    expect(find.text('Misleading Claims'), findsOneWidget);
    expect(find.text('Hidden Charges'), findsOneWidget);
    expect(find.text('How to Report Suspected Violations'), findsOneWidget);
    expect(find.text('Step 1: Capture the Ad or Price Quote'), findsOneWidget);
    expect(find.text('0 of 4 ready'), findsOneWidget);

    final firstCheckbox = find.byType(CheckboxListTile).first;
    await tester.ensureVisible(firstCheckbox);
    await tester.tap(firstCheckbox);
    await tester.pumpAndSettle();

    expect(find.text('1 of 4 ready'), findsOneWidget);
  });

  testWidgets('Official Indian resources screen shows verified contacts and legal distinction',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());

    final navBar = find.byType(BottomNavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Guides')));
    await tester.pumpAndSettle();

    final resourcesCard = find.text('Official Indian Complaint Resources');
    await tester.ensureVisible(resourcesCard);
    await tester.tap(resourcesCard);
    await tester.pumpAndSettle();

    expect(find.text('Legal Information vs. Legal Advice'), findsOneWidget);
    expect(find.text('Legal Information (What This App Provides)'), findsOneWidget);
    expect(find.text('Legal Advice (Not Provided Here)'), findsOneWidget);
    expect(find.text('National Consumer Helpline (NCH)'), findsOneWidget);
    expect(find.text('https://consumerhelpline.gov.in'), findsOneWidget);
    expect(find.text('1915'), findsOneWidget);
    expect(find.text('https://e-jagriti.gov.in'), findsOneWidget);
    expect(find.text('https://cybercrime.gov.in'), findsOneWidget);
    expect(find.text('1930'), findsOneWidget);
    expect(find.text('https://cms.rbi.org.in'), findsOneWidget);
    expect(find.text('14448'), findsOneWidget);
  });

  testWidgets('Search finds consumer rights, legal topics, guides, and shows empty state',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byTooltip('Search'));
    await tester.pumpAndSettle();

    final searchField = find.byType(TextField);
    expect(searchField, findsOneWidget);

    await tester.enterText(searchField, 'warranty');
    await tester.pumpAndSettle();
    expect(find.text('Product Warranties & Claims'), findsOneWidget);

    await tester.enterText(searchField, '1915');
    await tester.pumpAndSettle();
    expect(find.text('Official Indian Complaint Resources'), findsOneWidget);

    await tester.enterText(searchField, 'zzzznomatch');
    await tester.pumpAndSettle();
    expect(find.text('No results found'), findsOneWidget);
    expect(find.textContaining('zzzznomatch'), findsWidgets);

    await tester.tap(find.text('Clear Search'));
    await tester.pumpAndSettle();
    expect(find.text('No results found'), findsNothing);
    expect(find.textContaining('Showing '), findsOneWidget);
  });

  testWidgets('Bookmarks save rights and guides locally and display on Bookmarks screen',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());

    final navBar = find.byType(BottomNavigationBar);

    // Bookmark a consumer right
    await tester.tap(find.descendant(of: navBar, matching: find.text('Rights')));
    await tester.pumpAndSettle();
    final rights = find.byType(RightsScreen);
    final safetyCard =
        find.descendant(of: rights, matching: find.text('Right to Safety')).first;
    await tester.ensureVisible(safetyCard);
    await tester.tap(safetyCard);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Bookmark'));
    await tester.pumpAndSettle();
    expect(find.text('Saved to bookmarks'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Bookmark a guide
    await tester.tap(find.descendant(of: navBar, matching: find.text('Guides')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Open Guide'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Bookmark'));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Verify persistence via reload
    BookmarkStore.instance.resetForTest();
    await BookmarkStore.instance.load();

    // Display on Bookmarks screen
    await tester.tap(find.descendant(of: navBar, matching: find.text('Bookmarks')));
    await tester.pumpAndSettle();
    expect(find.text('Saved Bookmarks'), findsOneWidget);
    expect(find.text('Right to Safety'), findsOneWidget);
    expect(find.text('How to Raise a Consumer Complaint'), findsOneWidget);

    // Clear all returns to empty state
    await tester.tap(find.text('Clear all'));
    await tester.pumpAndSettle();
    expect(find.text('No Bookmarks Yet'), findsOneWidget);
  });

  testWidgets('Multiple-choice quiz provides instant feedback and final score',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());

    final navBar = find.byType(BottomNavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Quiz')));
    await tester.pumpAndSettle();

    expect(find.text('Consumer Rights Basics'), findsOneWidget);
    expect(find.text('Consumer Responsibilities'), findsOneWidget);
    await tester.tap(find.text('Start').first);
    await tester.pumpAndSettle();

    // Q1: correct answer
    await tester.tap(find.text('Right to Safety'));
    await tester.pumpAndSettle();
    expect(find.text('Correct!'), findsOneWidget);
    await tester.ensureVisible(find.text('Next Question'));
    await tester.tap(find.text('Next Question'));
    await tester.pumpAndSettle();

    // Q2: wrong answer shows feedback
    await tester.tap(find.text('Right to Safety'));
    await tester.pumpAndSettle();
    expect(find.text('Not quite right'), findsOneWidget);
    await tester.ensureVisible(find.text('Next Question'));
    await tester.tap(find.text('Next Question'));
    await tester.pumpAndSettle();

    // Q3: correct answer
    await tester.tap(find.text('Right to Choose'));
    await tester.pumpAndSettle();
    expect(find.text('Correct!'), findsOneWidget);
    await tester.ensureVisible(find.text('Next Question'));
    await tester.tap(find.text('Next Question'));
    await tester.pumpAndSettle();

    // Q4: correct answer
    await tester.tap(find.text('Your concerns are received and fairly considered'));
    await tester.pumpAndSettle();
    expect(find.text('Correct!'), findsOneWidget);
    await tester.ensureVisible(find.text('Next Question'));
    await tester.tap(find.text('Next Question'));
    await tester.pumpAndSettle();

    // Q5: correct answer and final score
    await tester.tap(find.text('Right to Redressal'));
    await tester.pumpAndSettle();
    expect(find.text('Correct!'), findsOneWidget);
    await tester.ensureVisible(find.text('See Final Score'));
    await tester.tap(find.text('See Final Score'));
    await tester.pumpAndSettle();

    expect(find.text('Final Score: 80%'), findsOneWidget);
    expect(find.text('4/5'), findsOneWidget);
    expect(find.text('Answer Review'), findsOneWidget);
    expect(find.text('Your answer: Right to Safety'), findsOneWidget);
    expect(find.text('Correct answer: Right to Information'), findsOneWidget);
    expect(find.textContaining('Explanation:'), findsWidgets);

    // Filter review to incorrect answers only
    await tester.ensureVisible(find.text('Incorrect (1)'));
    await tester.tap(find.text('Incorrect (1)'));
    await tester.pumpAndSettle();
    expect(find.text('Your answer: Right to Safety'), findsOneWidget);

    // Retry incorrect question only
    await tester.ensureVisible(find.text('Retry Incorrect (1)'));
    await tester.tap(find.text('Retry Incorrect (1)'));
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 1'), findsOneWidget);
    await tester.tap(find.text('Right to Information'));
    await tester.pumpAndSettle();
    expect(find.text('Correct!'), findsOneWidget);
    await tester.ensureVisible(find.text('See Final Score'));
    await tester.tap(find.text('See Final Score'));
    await tester.pumpAndSettle();
    expect(find.text('Final Score: 100%'), findsOneWidget);

    // Verify full quiz best score persisted locally
    QuizScoreStore.instance.resetForTest();
    await QuizScoreStore.instance.load(quizTopics.map((q) => q.id));

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('Best: 4/5'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });

  testWidgets('Learning progress tracks completed guides and quiz scores locally',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());

    final navBar = find.byType(BottomNavigationBar);

    // Mark Complaint Guide completed
    await tester.tap(find.descendant(of: navBar, matching: find.text('Guides')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Open Guide'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Complete'));
    await tester.tap(find.text('Complete'));
    await tester.pumpAndSettle();
    expect(find.text('Guide Completed'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Record a quiz score
    await QuizScoreStore.instance.recordScore('rights-basics', 4);

    // Simulate app restart restore
    ProgressStore.instance.resetForTest();
    QuizScoreStore.instance.resetForTest();
    await ProgressStore.instance.load();
    await QuizScoreStore.instance.load(quizTopics.map((q) => q.id));

    // Verify restored progress on Profile tab
    await tester.tap(find.descendant(of: navBar, matching: find.text('Profile')));
    await tester.pumpAndSettle();
    expect(find.text('Learning Progress'), findsOneWidget);
    expect(find.text('1/8'), findsOneWidget);
    expect(find.text('1/3'), findsOneWidget);
    expect(find.text('4/15 pts'), findsOneWidget);
    expect(find.text('4/5'), findsOneWidget);

    // Reset clears progress back to zero
    await tester.drag(find.byType(ListView), const Offset(0, -1000));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reset Learning Progress'));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView), const Offset(0, 1000));
    await tester.pumpAndSettle();
    expect(find.text('0/8'), findsOneWidget);
    expect(find.text('0/3'), findsOneWidget);
    expect(find.text('0/15 pts'), findsOneWidget);
  });

  testWidgets('Profile screen manages minimal display name, app settings, and clear local data',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());

    final navBar = find.byType(BottomNavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Profile')));
    await tester.pumpAndSettle();

    // Optional local-only display name edit
    expect(find.text('Guest User'), findsOneWidget);
    await tester.tap(find.byTooltip('Edit display name'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Asha');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Asha'), findsOneWidget);

    // Toggle App Settings
    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pumpAndSettle();
    expect(find.text('App Settings'), findsOneWidget);
    await tester.tap(find.text('Larger Reading Text'));
    await tester.pumpAndSettle();
    expect(AppSettingsStore.instance.largeText, isTrue);

    await tester.tap(find.text('Show Home Tips'));
    await tester.pumpAndSettle();
    expect(AppSettingsStore.instance.showHomeTip, isFalse);

    // Verify Privacy & Security card and Clear All Local Data confirmation
    await tester.drag(find.byType(ListView), const Offset(0, -600));
    await tester.pumpAndSettle();
    expect(find.text('Minimal & Secure by Design'), findsOneWidget);

    await tester.tap(find.text('Clear All Local Data'));
    await tester.pumpAndSettle();
    expect(find.text('Clear All Local Data?'), findsOneWidget);
    await tester.tap(find.text('Clear All'));
    await tester.pumpAndSettle();

    expect(AppSettingsStore.instance.displayName, 'Guest User');
    expect(AppSettingsStore.instance.largeText, isFalse);
    expect(AppSettingsStore.instance.showHomeTip, isTrue);
  });

  testWidgets('Local storage restores sanitized data and handles storage errors safely',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);

    // Seed mixed valid and invalid local values to verify safe restoration
    SharedPreferences.setMockInitialValues({
      'bookmarked_right_ids': ['safety', '  '],
      'bookmarked_guide_ids': ['complaint-guide'],
      'completed_guide_ids': ['complaint-guide', 'unknown-guide-id'],
      'quiz_best_rights-basics': 5,
      'quiz_last_rights-basics': -3,
      'quiz_best_responsibilities': 'not-an-int',
    });

    await BookmarkStore.instance.load();
    await ProgressStore.instance.load();
    await QuizScoreStore.instance.load(quizTopics.map((q) => q.id));

    expect(BookmarkStore.instance.rightIds, {'safety'});
    expect(BookmarkStore.instance.guideIds, {'complaint-guide'});
    expect(ProgressStore.instance.completedGuideIds, {'complaint-guide'});
    expect(QuizScoreStore.instance.bestScore('rights-basics'), 5);
    expect(QuizScoreStore.instance.lastScore('rights-basics'), isNull);
    expect(QuizScoreStore.instance.bestScore('responsibilities'), isNull);
    // Type mismatch on quiz_best_responsibilities should be captured safely
    expect(LocalStorageService.instance.hasError, isTrue);

    // Simulate a hard storage failure while loading and verify graceful retry
    LocalStorageService.instance.resetForTest();
    LocalStorageService.instance.setProviderForTest(
      () async => throw Exception('Disk unavailable'),
    );
    await BookmarkStore.instance.load();
    expect(LocalStorageService.instance.hasError, isTrue);

    await tester.pumpWidget(const MyApp());
    final navBar = find.byType(BottomNavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Profile')));
    await tester.pumpAndSettle();

    expect(find.text('Storage Notice'), findsOneWidget);

    // Restore working provider and press Retry
    SharedPreferences.setMockInitialValues({
      'completed_guide_ids': ['warranties'],
      'quiz_best_rights-basics': 4,
    });
    LocalStorageService.instance.setProviderForTest(SharedPreferences.getInstance);
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.text('Storage Notice'), findsNothing);
    expect(find.text('1/8'), findsOneWidget);
    expect(find.text('4/5'), findsOneWidget);
  });

  testWidgets('Handles loading, searching, and saving errors with retry indicators',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);

    // 1. Loading error -> Retry succeeds
    var failLoad = true;
    await tester.pumpWidget(
      MaterialApp(
        home: BootstrapScreen(
          loader: () async {
            if (failLoad) {
              throw Exception('Load failed');
            }
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Unable to Load Data'), findsOneWidget);

    failLoad = false;
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text('Hello! Know Your Consumer Rights'), findsOneWidget);

    // 2. Search error -> Retry Search succeeds
    var failSearch = true;
    await tester.pumpWidget(
      MaterialApp(
        home: SearchScreen(
          indexLoader: () async {
            if (failSearch) {
              throw Exception('Index failed');
            }
            return buildSearchIndex();
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Search Unavailable'), findsOneWidget);

    failSearch = false;
    await tester.tap(find.text('Retry Search'));
    await tester.pumpAndSettle();
    expect(find.text('Search Unavailable'), findsNothing);
    expect(find.textContaining('Showing '), findsOneWidget);

    // 3. Save error shows red SnackBar with Retry
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    final navBar = find.byType(BottomNavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Rights')));
    await tester.pumpAndSettle();
    final rights = find.byType(RightsScreen);
    final safetyCard =
        find.descendant(of: rights, matching: find.text('Right to Safety')).first;
    await tester.ensureVisible(safetyCard);
    await tester.tap(safetyCard);
    await tester.pumpAndSettle();

    LocalStorageService.instance.setProviderForTest(
      () async => throw Exception('Write failed'),
    );
    await tester.tap(find.byTooltip('Bookmark'));
    await tester.pumpAndSettle();
    expect(find.text('Could not save bookmark locally.'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);

    LocalStorageService.instance.setProviderForTest(SharedPreferences.getInstance);
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
  });

  testWidgets('All tabs and sub-screens render cleanly on compact phone (320x640, large text) and tablet (840x600)',
      (WidgetTester tester) async {
    addTearDown(tester.view.reset);

    // Compact Android phone with larger reading text enabled
    tester.view.physicalSize = const Size(640, 1280);
    tester.view.devicePixelRatio = 2.0;
    await AppSettingsStore.instance.setLargeText(true);
    await BookmarkStore.instance.toggleRight('safety');
    await BookmarkStore.instance.toggleGuide('complaint-guide');

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    final navBar = find.byType(BottomNavigationBar);
    for (final label in ['Home', 'Rights', 'Guides', 'Quiz', 'Bookmarks', 'Profile']) {
      await tester.tap(find.descendant(of: navBar, matching: find.text(label)));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'Overflow on $label (320x640)');
    }

    // Open Search on compact phone
    await tester.tap(find.byTooltip('Search'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull, reason: 'Overflow on Search (320x640)');
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Open Quiz Play screen on compact phone
    await tester.tap(find.descendant(of: navBar, matching: find.text('Quiz')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start').first);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull, reason: 'Overflow on QuizPlay (320x640)');
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Tablet landscape layout
    tester.view.physicalSize = const Size(1680, 1200);
    tester.view.devicePixelRatio = 2.0;
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    for (final label in ['Home', 'Rights', 'Guides', 'Quiz', 'Bookmarks', 'Profile']) {
      await tester.tap(find.descendant(of: navBar, matching: find.text(label)));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'Overflow on $label (840x600)');
    }
  });

  testWidgets('Bottom navigation switches across all 6 tabs cleanly',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());

    final navBar = find.byType(BottomNavigationBar);
    expect(navBar, findsOneWidget);

    const tabs = [
      ('Home', 'Hello! Know Your Consumer Rights'),
      ('Rights', 'Know Your Rights'),
      ('Guides', 'Step-by-Step Guides'),
      ('Quiz', 'Knowledge Quiz'),
      ('Bookmarks', 'No Bookmarks Yet'),
      ('Profile', 'Guest User'),
    ];

    for (final (label, heading) in tabs) {
      await tester.tap(
        find.descendant(of: navBar, matching: find.text(label)),
      );
      await tester.pumpAndSettle();
      expect(find.text(heading), findsOneWidget);
    }
  });
}
