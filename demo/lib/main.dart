import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'models/quiz_content.dart';
import 'services/app_settings_store.dart';
import 'services/bookmark_store.dart';
import 'services/progress_store.dart';
import 'services/quiz_score_store.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await BookmarkStore.instance.load();
  await ProgressStore.instance.load();
  await QuizScoreStore.instance.load(quizTopics.map((q) => q.id));
  await AppSettingsStore.instance.load();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = AppSettingsStore.instance;

    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) {
        return MaterialApp(
          title: 'Demo',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          builder: (context, child) {
            final mediaQuery = MediaQuery.of(context);
            final scale = settings.largeText ? 1.12 : 1.0;
            return MediaQuery(
              data: mediaQuery.copyWith(
                textScaler: TextScaler.linear(scale),
              ),
              child: child ?? const SizedBox.shrink(),
            );
          },
          home: const AppShell(),
        );
      },
    );
  }
}
