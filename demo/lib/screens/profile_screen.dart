import 'package:material_ui/material_ui.dart';

import '../models/quiz_content.dart';
import '../services/app_settings_store.dart';
import '../services/bookmark_store.dart';
import '../services/progress_store.dart';
import '../services/quiz_score_store.dart';
import '../theme/app_theme.dart';
import '../widgets/storage_error_banner.dart';

/// Privacy-first Profile screen combining minimal local-only identity,
/// live learning progress, app settings, and clear data security controls.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _editDisplayName(
    BuildContext context,
    AppSettingsStore settings,
  ) async {
    final result = await showDialog<String>(
      context: context,
      builder: (_) => _DisplayNameDialog(
        initialName: settings.hasCustomName ? settings.displayName : '',
      ),
    );

    if (result == null || !context.mounted) return;
    final saved = await settings.setDisplayName(result);
    if (!context.mounted) return;
    final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();
    if (saved) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Display name updated locally')),
      );
    } else {
      messenger.showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFFDC2626),
          content: const Text('Could not save display name locally.'),
          action: SnackBarAction(
            label: 'Retry',
            textColor: AppColors.white,
            onPressed: () => settings.setDisplayName(result),
          ),
        ),
      );
    }
  }

  Future<void> _confirmClearAllData(
    BuildContext context, {
    required ProgressStore progressStore,
    required QuizScoreStore quizStore,
    required BookmarkStore bookmarkStore,
    required AppSettingsStore settingsStore,
  }) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.white,
          shape: RoundedRectangleBorder(borderRadius: AppRadii.card),
          title: const Text('Clear All Local Data?'),
          content: const Text(
            'This removes your optional display name, saved bookmarks, completed guides, quiz scores, and app settings from this device.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFDC2626),
              ),
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Clear All'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !context.mounted) return;
    await bookmarkStore.clearAll();
    await progressStore.clearAll();
    await quizStore.clearAll(quizTopics.map((q) => q.id));
    await settingsStore.resetAll();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('All local data cleared')),
      );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final progressStore = ProgressStore.instance;
    final quizStore = QuizScoreStore.instance;
    final bookmarkStore = BookmarkStore.instance;
    final settingsStore = AppSettingsStore.instance;

    return ListenableBuilder(
      listenable: Listenable.merge([
        progressStore,
        quizStore,
        bookmarkStore,
        settingsStore,
      ]),
      builder: (context, _) {
        final completedGuides = progressStore.completedGuidesCount;
        final totalGuides = progressStore.totalGuides;

        var completedQuizzes = 0;
        var totalBestPoints = 0;
        var totalMaxPoints = 0;
        for (final quiz in quizTopics) {
          totalMaxPoints += quiz.questions.length;
          final best = quizStore.bestScore(quiz.id);
          if (best != null) {
            completedQuizzes++;
            totalBestPoints += best;
          }
        }

        final totalUnits = totalGuides + quizTopics.length;
        final doneUnits = completedGuides + completedQuizzes;
        final overallRatio = totalUnits == 0 ? 0.0 : doneUnits / totalUnits;
        final overallPercent = (overallRatio * 100).round();

        return ListView(
          padding: AppSpacing.screenPadding,
          children: [
            const StorageErrorBanner(),
            // Minimal, local-only profile card
            Card(
              child: Padding(
                padding: AppSpacing.cardPadding,
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: AppColors.emeraldSoft,
                        borderRadius: AppRadii.pill,
                      ),
                      child: const Icon(
                        Icons.person_outline,
                        color: AppColors.emerald,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            settingsStore.displayName,
                            style: textTheme.titleLarge,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            'Local-only profile • No account required',
                            style: textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Edit display name',
                      icon: const Icon(
                        Icons.edit_outlined,
                        color: AppColors.emerald,
                        size: 20,
                      ),
                      onPressed: () =>
                          _editDisplayName(context, settingsStore),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // Learning Progress overview card
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: AppColors.emerald,
                borderRadius: AppRadii.card,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Learning Progress',
                          style: textTheme.titleLarge?.copyWith(
                            color: AppColors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        '$overallPercent%',
                        style: textTheme.headlineMedium?.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ClipRRect(
                    borderRadius: AppRadii.pill,
                    child: LinearProgressIndicator(
                      value: overallRatio,
                      minHeight: 8,
                      backgroundColor: AppColors.white.withValues(alpha: 0.25),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    '$doneUnits of $totalUnits milestones completed',
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.white.withValues(alpha: 0.92),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // Stat tiles row
            Row(
              children: [
                Expanded(
                  child: _ProgressStatCard(
                    icon: Icons.menu_book_outlined,
                    label: 'Guides',
                    value: '$completedGuides/$totalGuides',
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _ProgressStatCard(
                    icon: Icons.quiz_outlined,
                    label: 'Quizzes',
                    value: '$completedQuizzes/${quizTopics.length}',
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _ProgressStatCard(
                    icon: Icons.bookmark_outline,
                    label: 'Saved',
                    value: '${bookmarkStore.totalCount}',
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),

            // Quiz scores card
            Card(
              clipBehavior: Clip.antiAlias,
              child: Padding(
                padding: AppSpacing.cardPadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Quiz Scores',
                            style: textTheme.titleMedium,
                          ),
                        ),
                        Text(
                          '$totalBestPoints/$totalMaxPoints pts',
                          style: textTheme.bodySmall?.copyWith(
                            color: AppColors.emeraldDark,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm + 4),
                    for (var i = 0; i < quizTopics.length; i++) ...[
                      Builder(
                        builder: (_) {
                          final quiz = quizTopics[i];
                          final best = quizStore.bestScore(quiz.id);
                          return Row(
                            children: [
                              Icon(
                                best != null
                                    ? Icons.check_circle_rounded
                                    : Icons.radio_button_unchecked_rounded,
                                color: best != null
                                    ? AppColors.emerald
                                    : AppColors.textMuted,
                                size: 20,
                              ),
                              const SizedBox(width: AppSpacing.sm + 4),
                              Expanded(
                                child: Text(
                                  quiz.title,
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),
                              Text(
                                best != null
                                    ? '$best/${quiz.questions.length}'
                                    : 'Not started',
                                style: textTheme.bodySmall?.copyWith(
                                  color: best != null
                                      ? AppColors.emeraldDark
                                      : AppColors.textMuted,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      if (i < quizTopics.length - 1) ...[
                        const SizedBox(height: AppSpacing.sm),
                        const Divider(),
                        const SizedBox(height: AppSpacing.sm),
                      ],
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // App Settings section
            Text('App Settings', style: textTheme.titleMedium),
            const SizedBox(height: AppSpacing.sm + 4),
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  SwitchListTile(
                    value: settingsStore.largeText,
                    onChanged: (value) async {
                      final saved = await settingsStore.setLargeText(value);
                      if (!saved && context.mounted) {
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              backgroundColor: const Color(0xFFDC2626),
                              content: const Text(
                                'Could not save text size setting locally.',
                              ),
                              action: SnackBarAction(
                                label: 'Retry',
                                textColor: AppColors.white,
                                onPressed: () =>
                                    settingsStore.setLargeText(value),
                              ),
                            ),
                          );
                      }
                    },
                    secondary: const Icon(
                      Icons.text_fields_rounded,
                      color: AppColors.emerald,
                    ),
                    activeTrackColor: AppColors.emeraldLight,
                    activeThumbColor: AppColors.emerald,
                    title: Text(
                      'Larger Reading Text',
                      style: textTheme.titleMedium?.copyWith(fontSize: 15),
                    ),
                    subtitle: Text(
                      'Increase font size for comfortable reading',
                      style: textTheme.bodySmall,
                    ),
                  ),
                  const Divider(),
                  SwitchListTile(
                    value: settingsStore.showHomeTip,
                    onChanged: (value) async {
                      final saved = await settingsStore.setShowHomeTip(value);
                      if (!saved && context.mounted) {
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              backgroundColor: const Color(0xFFDC2626),
                              content: const Text(
                                'Could not save Home tips setting locally.',
                              ),
                              action: SnackBarAction(
                                label: 'Retry',
                                textColor: AppColors.white,
                                onPressed: () =>
                                    settingsStore.setShowHomeTip(value),
                              ),
                            ),
                          );
                      }
                    },
                    secondary: const Icon(
                      Icons.lightbulb_outline_rounded,
                      color: AppColors.emerald,
                    ),
                    activeTrackColor: AppColors.emeraldLight,
                    activeThumbColor: AppColors.emerald,
                    title: Text(
                      'Show Home Tips',
                      style: textTheme.titleMedium?.copyWith(fontSize: 15),
                    ),
                    subtitle: Text(
                      'Display the daily Consumer Tip on Home',
                      style: textTheme.bodySmall,
                    ),
                  ),
                  const Divider(),
                  _SettingsTile(
                    icon: Icons.palette_outlined,
                    title: 'Appearance',
                    subtitle: 'Emerald Green, White & Light Grey',
                    onTap: () {
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Using Emerald Green, White & Light Grey theme',
                            ),
                          ),
                        );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Privacy & Data Security section
            Text('Privacy & Data', style: textTheme.titleMedium),
            const SizedBox(height: AppSpacing.sm + 4),
            Container(
              padding: AppSpacing.cardPadding,
              decoration: BoxDecoration(
                color: AppColors.emeraldSoft,
                borderRadius: AppRadii.card,
                border: Border.all(color: AppColors.emeraldLight),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.lock_outline_rounded,
                    color: AppColors.emeraldDark,
                    size: 20,
                  ),
                  const SizedBox(width: AppSpacing.sm + 4),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Minimal & Secure by Design',
                          style: textTheme.labelLarge?.copyWith(
                            color: AppColors.emeraldDark,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          'No email, phone number, password, or cloud account is collected. Your display name, bookmarks, guide progress, and quiz scores stay strictly on this device.',
                          style: textTheme.bodySmall?.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm + 4),
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  _SettingsTile(
                    icon: Icons.restart_alt_rounded,
                    title: 'Reset Learning Progress',
                    subtitle: 'Clear completed guides and saved quiz scores',
                    onTap: () async {
                      await progressStore.clearAll();
                      await quizStore.clearAll(quizTopics.map((q) => q.id));
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          const SnackBar(
                            content: Text('Learning progress reset'),
                          ),
                        );
                    },
                  ),
                  const Divider(),
                  _SettingsTile(
                    icon: Icons.delete_outline_rounded,
                    title: 'Clear All Local Data',
                    subtitle:
                        'Remove nickname, bookmarks, progress, and settings',
                    iconColor: const Color(0xFFDC2626),
                    onTap: () => _confirmClearAllData(
                      context,
                      progressStore: progressStore,
                      quizStore: quizStore,
                      bookmarkStore: bookmarkStore,
                      settingsStore: settingsStore,
                    ),
                  ),
                  const Divider(),
                  _SettingsTile(
                    icon: Icons.info_outline_rounded,
                    title: 'About Demo',
                    subtitle: 'Version 1.0.0 • General legal information only',
                    onTap: () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
        );
      },
    );
  }
}

class _ProgressStatCard extends StatelessWidget {
  const _ProgressStatCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.sm + 4,
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.emerald, size: 20),
            const SizedBox(height: AppSpacing.xs),
            Text(
              value,
              style: textTheme.titleMedium?.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
            Text(label, style: textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.iconColor = AppColors.emerald,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListTile(
      leading: Icon(icon, color: iconColor),
      title: Text(title, style: textTheme.titleMedium?.copyWith(fontSize: 15)),
      subtitle: Text(subtitle, style: textTheme.bodySmall),
      trailing: const Icon(
        Icons.chevron_right_rounded,
        color: AppColors.textMuted,
      ),
      onTap: onTap,
    );
  }
}

class _DisplayNameDialog extends StatefulWidget {
  const _DisplayNameDialog({required this.initialName});

  final String initialName;

  @override
  State<_DisplayNameDialog> createState() => _DisplayNameDialogState();
}

class _DisplayNameDialogState extends State<_DisplayNameDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialName);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(borderRadius: AppRadii.card),
      title: const Text('Edit Display Name'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Optional nickname saved only on this device. No email, phone number, or account is required.',
          ),
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: _controller,
            autofocus: true,
            maxLength: AppSettingsStore.maxNameLength,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(
              hintText: 'e.g., Guest User',
              prefixIcon: Icon(Icons.person_outline_rounded),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_controller.text),
          child: const Text('Save'),
        ),
      ],
    );
  }
}
