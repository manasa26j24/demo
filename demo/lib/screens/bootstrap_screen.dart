import 'package:material_ui/material_ui.dart';

import '../app.dart';
import '../models/quiz_content.dart';
import '../services/app_settings_store.dart';
import '../services/bookmark_store.dart';
import '../services/local_storage_service.dart';
import '../services/progress_store.dart';
import '../services/quiz_score_store.dart';
import '../theme/app_theme.dart';
import '../widgets/responsive_container.dart';
import '../widgets/state_feedback.dart';

/// Restores saved local data with a loading indicator and offers Retry or
/// Continue Offline if loading fails.
class BootstrapScreen extends StatefulWidget {
  const BootstrapScreen({
    super.key,
    this.loader,
  });

  final Future<void> Function()? loader;

  @override
  State<BootstrapScreen> createState() => _BootstrapScreenState();
}

class _BootstrapScreenState extends State<BootstrapScreen> {
  bool _loading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() {
      _loading = true;
      _errorMessage = null;
    });

    try {
      if (widget.loader != null) {
        await widget.loader!();
      } else {
        LocalStorageService.instance.clearError();
        await BookmarkStore.instance.load();
        await ProgressStore.instance.load();
        await QuizScoreStore.instance.load(quizTopics.map((q) => q.id));
        await AppSettingsStore.instance.load();
        final storageError = LocalStorageService.instance.lastError;
        if (storageError != null) {
          throw Exception(storageError);
        }
      }
      if (!mounted) return;
      setState(() {
        _loading = false;
        _errorMessage = null;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _errorMessage =
            'We couldn’t restore your saved bookmarks and progress right now. You can retry or continue offline.';
      });
    }
  }

  void _continueOffline() {
    setState(() {
      _loading = false;
      _errorMessage = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        body: SafeArea(
          child: ResponsiveContainer(
            child: Padding(
              padding: AppSpacing.screenPadding,
              child: LoadingStateCard(
                message: 'Loading your saved data...',
                subtitle: 'Restoring bookmarks, progress, and quiz scores',
              ),
            ),
          ),
        ),
      );
    }

    if (_errorMessage != null) {
      return Scaffold(
        body: SafeArea(
          child: ResponsiveContainer(
            child: Padding(
              padding: AppSpacing.screenPadding,
              child: ErrorStateCard(
                title: 'Unable to Load Data',
                message: _errorMessage!,
                onRetry: _loadData,
                retryLabel: 'Retry',
                secondaryLabel: 'Continue',
                onSecondary: _continueOffline,
              ),
            ),
          ),
        ),
      );
    }

    return const AppShell();
  }
}
