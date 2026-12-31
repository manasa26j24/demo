import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class GuidesScreen extends StatelessWidget {
  const GuidesScreen({super.key});

  static const _guides = [
    (
      icon: Icons.description_outlined,
      title: 'How to File a Formal Complaint',
      duration: '4 min read',
      summary: 'Step-by-step checklist for documenting and submitting claims.',
    ),
    (
      icon: Icons.verified_user_outlined,
      title: 'Online Privacy Quick Start',
      duration: '3 min read',
      summary: 'Simple steps to secure accounts and manage permissions.',
    ),
    (
      icon: Icons.support_agent_outlined,
      title: 'Getting Free Legal Assistance',
      duration: '5 min read',
      summary: 'Where to find local clinics, helplines, and support resources.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListView.separated(
      padding: AppSpacing.screenPadding,
      itemCount: _guides.length + 1,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm + 4),
      itemBuilder: (context, index) {
        if (index == 0) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Step-by-Step Guides', style: textTheme.headlineMedium),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Practical guides written in plain, easy-to-follow language.',
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.xs),
            ],
          );
        }

        final guide = _guides[index - 1];
        return Card(
          child: Padding(
            padding: AppSpacing.cardPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.sm),
                      decoration: BoxDecoration(
                        color: AppColors.emeraldSoft,
                        borderRadius: BorderRadius.circular(AppRadii.md),
                      ),
                      child: Icon(
                        guide.icon,
                        color: AppColors.emerald,
                        size: 20,
                      ),
                    ),
                    const Spacer(),
                    Chip(label: Text(guide.duration)),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm + 4),
                Text(guide.title, style: textTheme.titleMedium),
                const SizedBox(height: AppSpacing.xs),
                Text(guide.summary, style: textTheme.bodyMedium),
              ],
            ),
          ),
        );
      },
    );
  }
}
