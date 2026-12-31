import 'package:material_ui/material_ui.dart';

import '../services/progress_store.dart';
import '../theme/app_theme.dart';

/// Card placed at the end of each guide so users can save completion state.
class CompleteGuideCard extends StatelessWidget {
  const CompleteGuideCard({
    super.key,
    required this.guideId,
  });

  final String guideId;

  @override
  Widget build(BuildContext context) {
    final store = ProgressStore.instance;
    final textTheme = Theme.of(context).textTheme;

    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final completed = store.isGuideCompleted(guideId);

        return Container(
          padding: AppSpacing.cardPadding,
          decoration: BoxDecoration(
            color: completed ? AppColors.emeraldSoft : AppColors.white,
            borderRadius: AppRadii.card,
            border: Border.all(
              color: completed ? AppColors.emeraldLight : AppColors.border,
            ),
          ),
          child: Row(
            children: [
              Icon(
                completed
                    ? Icons.check_circle_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: completed ? AppColors.emerald : AppColors.textMuted,
                size: 24,
              ),
              const SizedBox(width: AppSpacing.sm + 4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      completed ? 'Guide Completed' : 'Finished reading?',
                      style: textTheme.titleMedium?.copyWith(
                        fontSize: 15,
                        color: completed
                            ? AppColors.emeraldDark
                            : AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      completed
                          ? 'Saved to your learning progress.'
                          : 'Mark this guide complete to track your progress.',
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              if (completed)
                OutlinedButton(
                  onPressed: () async {
                    await store.toggleGuideCompleted(guideId);
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        const SnackBar(
                          content: Text('Guide marked incomplete'),
                        ),
                      );
                  },
                  child: const Text('Undo'),
                )
              else
                FilledButton(
                  onPressed: () async {
                    await store.toggleGuideCompleted(guideId);
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        const SnackBar(
                          content: Text('Guide marked as completed'),
                        ),
                      );
                  },
                  child: const Text('Complete'),
                ),
            ],
          ),
        );
      },
    );
  }
}
