import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'screens/bootstrap_screen.dart';
import 'services/app_settings_store.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp(useBootstrap: true));
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    this.useBootstrap = false,
  });

  final bool useBootstrap;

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
          home: useBootstrap ? const BootstrapScreen() : const AppShell(),
        );
      },
    );
  }
}
