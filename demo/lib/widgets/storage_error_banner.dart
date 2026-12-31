import 'package:material_ui/material_ui.dart';

import '../models/quiz_content.dart';
import '../services/app_settings_store.dart';
import '../services/bookmark_store.dart';
import '../services/local_storage_service.dart';
import '../services/progress_store.dart';
import '../services/quiz_score_store.dart';
import '../theme/app_theme.dart';

/// Displays a subtle warning banner when local storage encounters an error,
/// allowing the user to retry loading saved data or dismiss the message.
class StorageErrorBanner extends StatelessWidget {
  const StorageErrorBanner({super.key});

  Future<void> _retryLoad() async {
    final storage = LocalStorageService.instance;
    storage.clearError();
    await BookmarkStore.instance.load();
    await ProgressStore.instance.load();
    await QuizScoreStore.instance.load(quizTopics.map((q) => q.id));
    await AppSettingsStore.instance.load();
  }

  @override
  Widget build(BuildContext context) {
    final storage = LocalStorageService.instance;
    final textTheme = Theme.of(context).textTheme;

    return ListenableBuilder(
      listenable: storage,
      builder: (context, _) {
        final message = storage.lastError;
        if (message == null) return const SizedBox.shrink();

        return Container(
          margin: const EdgeInsets.only(bottom: AppSpacing.md),
          padding: AppSpacing.cardPadding,
          decoration: BoxDecoration(
            color: const Color(0xFFFEF2F2),
            borderRadius: AppRadii.card,
            border: Border.all(
              color: const Color(0xFFDC2626).withValues(alpha: 0.35),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.warning_amber_rounded,
                color: Color(0xFFDC2626),
                size: 20,
              ),
              const SizedBox(width: AppSpacing.sm + 4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Storage Notice',
                      style: textTheme.labelLarge?.copyWith(
                        color: const Color(0xFFDC2626),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      message,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: AppSpacing.sm,
                      children: [
                        TextButton(
                          onPressed: _retryLoad,
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.emeraldDark,
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                              vertical: AppSpacing.xs,
                            ),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text('Retry'),
                        ),
                        TextButton(
                          onPressed: storage.clearError,
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.textSecondary,
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                              vertical: AppSpacing.xs,
                            ),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text('Dismiss'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
