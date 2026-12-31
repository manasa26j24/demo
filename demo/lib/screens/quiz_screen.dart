import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  static const _quizzes = [
    (
      icon: Icons.gavel_outlined,
      title: 'Everyday Rights Basics',
      questions: '5 questions',
    ),
    (
      icon: Icons.shield_outlined,
      title: 'Digital Safety Check',
      questions: '5 questions',
    ),
    (
      icon: Icons.shopping_bag_outlined,
      title: 'Consumer Protection Quiz',
      questions: '5 questions',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListView.separated(
      padding: AppSpacing.screenPadding,
      itemCount: _quizzes.length + 1,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm + 4),
      itemBuilder: (context, index) {
        if (index == 0) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Knowledge Quiz', style: textTheme.headlineMedium),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Practice what you learned with short, quick quizzes.',
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.xs),
            ],
          );
        }

        final quiz = _quizzes[index - 1];
        return Card(
          child: Padding(
            padding: AppSpacing.cardPadding,
            child: Row(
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
                      Text(quiz.questions, style: textTheme.bodySmall),
                    ],
                  ),
                ),
                FilledButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${quiz.title} is ready to build.'),
                      ),
                    );
                  },
                  child: const Text('Start'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
