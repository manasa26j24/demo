import 'package:material_ui/material_ui.dart';

import '../models/quiz_content.dart';
import '../theme/app_theme.dart';
import 'quiz_play_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final Map<String, int> _bestScores = {};

  Future<void> _startQuiz(QuizTopic quiz) async {
    final result = await Navigator.of(context).push<int>(
      MaterialPageRoute<int>(
        builder: (_) => QuizPlayScreen(quiz: quiz),
      ),
    );
    if (result == null || !mounted) return;
    final previous = _bestScores[quiz.id];
    if (previous == null || result > previous) {
      setState(() {
        _bestScores[quiz.id] = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListView.separated(
      padding: AppSpacing.screenPadding,
      itemCount: quizTopics.length + 1,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm + 4),
      itemBuilder: (context, index) {
        if (index == 0) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Knowledge Quiz', style: textTheme.headlineMedium),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Practice consumer rights and responsibilities with instant answer feedback and final scores.',
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.xs),
            ],
          );
        }

        final quiz = quizTopics[index - 1];
        final bestScore = _bestScores[quiz.id];

        return Card(
          child: Padding(
            padding: AppSpacing.cardPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.sm + 2),
                      decoration: BoxDecoration(
                        color: AppColors.emeraldSoft,
                        borderRadius: BorderRadius.circular(AppRadii.md),
                      ),
                      child: Icon(quiz.icon, color: AppColors.emerald, size: 22),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(quiz.title, style: textTheme.titleMedium),
                          const SizedBox(height: AppSpacing.xs),
                          Text(quiz.subtitle, style: textTheme.bodyMedium),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm + 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.xs,
                        children: [
                          Chip(label: Text('${quiz.questions.length} questions')),
                          if (bestScore != null)
                            Chip(
                              label: Text(
                                'Best: $bestScore/${quiz.questions.length}',
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    FilledButton(
                      onPressed: () => _startQuiz(quiz),
                      child: const Text('Start'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
