import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class RightsScreen extends StatelessWidget {
  const RightsScreen({super.key});

  static const _topics = [
    (
      icon: Icons.balance_outlined,
      title: 'Fundamental Rights',
      description: 'Core protections guaranteed equally to every citizen.',
    ),
    (
      icon: Icons.shopping_bag_outlined,
      title: 'Consumer Rights',
      description: 'Fair pricing, safety standards, and dispute remedies.',
    ),
    (
      icon: Icons.work_outline,
      title: 'Workplace Rights',
      description: 'Safe working conditions, fair pay, and equal opportunity.',
    ),
    (
      icon: Icons.shield_outlined,
      title: 'Digital & Privacy Rights',
      description: 'Protect your personal data and stay safe online.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListView.separated(
      padding: AppSpacing.screenPadding,
      itemCount: _topics.length + 1,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm + 4),
      itemBuilder: (context, index) {
        if (index == 0) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Know Your Rights', style: textTheme.headlineMedium),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Browse clear summaries of essential everyday rights.',
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.xs),
            ],
          );
        }

        final topic = _topics[index - 1];
        return Card(
          child: Padding(
            padding: AppSpacing.cardPadding,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(AppSpacing.sm + 2),
                  decoration: BoxDecoration(
                    color: AppColors.emeraldSoft,
                    borderRadius: BorderRadius.circular(AppRadii.md),
                  ),
                  child: Icon(topic.icon, color: AppColors.emerald, size: 22),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(topic.title, style: textTheme.titleMedium),
                      const SizedBox(height: AppSpacing.xs),
                      Text(topic.description, style: textTheme.bodyMedium),
                    ],
                  ),
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.textMuted,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
