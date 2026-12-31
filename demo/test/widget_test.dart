import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:demo/main.dart';
import 'package:demo/theme/app_theme.dart';

void main() {
  testWidgets('Applies emerald green, white, and light grey theme',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.theme?.colorScheme.primary, AppColors.emerald);
    expect(materialApp.theme?.colorScheme.surface, AppColors.white);
    expect(materialApp.theme?.scaffoldBackgroundColor, AppColors.background);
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
      ('Home', 'Welcome to Demo'),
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
