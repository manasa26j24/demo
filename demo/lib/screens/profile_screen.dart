import 'package:material_ui/material_ui.dart';

import '../models/quiz_content.dart';
import '../services/bookmark_store.dart';
import '../services/progress_store.dart';
import '../services/quiz_score_store.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final progressStore = ProgressStore.instance;
    final quizStore = QuizScoreStore.instance;
    final bookmarkStore = BookmarkStore.instance;

    return ListenableBuilder(
      listenable: Listenable.merge([progressStore, quizStore, bookmarkStore]),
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
            // User card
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
                          Text('Guest User', style: textTheme.titleLarge),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            'Progress saved locally on this device',
                            style: textTheme.bodyMedium,
                          ),
                        ],
                      ),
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
            const SizedBox(height: AppSpacing.md),

            // Settings card
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  _SettingsTile(
                    icon: Icons.palette_outlined,
                    title: 'Appearance',
                    subtitle: 'Emerald Green, White & Light Grey',
                    onTap: () {},
                  ),
                  const Divider(),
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
                    icon: Icons.info_outline_rounded,
                    title: 'About Demo',
                    subtitle: 'Version 1.0.0',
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
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListTile(
      leading: Icon(icon, color: AppColors.emerald),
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
