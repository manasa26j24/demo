import 'package:material_ui/material_ui.dart';

import '../services/progress_store.dart';
import '../theme/app_theme.dart';

/// Card placed at the end of each guide so users can save completion state
/// with an inline saving indicator and Retry feedback on storage errors.
class CompleteGuideCard extends StatefulWidget {
  const CompleteGuideCard({
    super.key,
    required this.guideId,
  });

  final String guideId;

  @override
  State<CompleteGuideCard> createState() => _CompleteGuideCardState();
}

class _CompleteGuideCardState extends State<CompleteGuideCard> {
  bool _saving = false;

  Future<void> _handleToggle() async {
    if (_saving) return;
    setState(() => _saving = true);

    final (completed, persisted) =
        await ProgressStore.instance.toggleGuideCompletedWithStatus(
      widget.guideId,
    );

    if (!mounted) return;
    setState(() => _saving = false);

    final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();
    if (persisted) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            completed ? 'Guide marked as completed' : 'Guide marked incomplete',
          ),
        ),
      );
    } else {
      messenger.showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFFDC2626),
          content: const Text('Could not save guide progress locally.'),
          action: SnackBarAction(
            label: 'Retry',
            textColor: AppColors.white,
            onPressed: _handleToggle,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final store = ProgressStore.instance;
    final textTheme = Theme.of(context).textTheme;

    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final completed = store.isGuideCompleted(widget.guideId);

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
              if (_saving)
                const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor:
                        AlwaysStoppedAnimation<Color>(AppColors.emerald),
                  ),
                )
              else if (completed)
                OutlinedButton(
                  onPressed: _handleToggle,
                  child: const Text('Undo'),
                )
              else
                FilledButton(
                  onPressed: _handleToggle,
                  child: const Text('Complete'),
                ),
            ],
          ),
        );
      },
    );
  }
}
