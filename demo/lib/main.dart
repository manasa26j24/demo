import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'models/quiz_content.dart';
import 'services/bookmark_store.dart';
import 'services/progress_store.dart';
import 'services/quiz_score_store.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await BookmarkStore.instance.load();
  await ProgressStore.instance.load();
  await QuizScoreStore.instance.load(quizTopics.map((q) => q.id));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const AppShell(),
    );
  }
}
