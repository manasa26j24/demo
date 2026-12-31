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
    expect(find.text('Modern Emerald Theme'), findsOneWidget);
    expect(find.text('Color Palette'), findsOneWidget);
  });

  testWidgets('Counter increments and resets cleanly',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.text('Reset'));
    await tester.pump();

    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);
  });
}
