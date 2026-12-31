import 'package:material_ui/material_ui.dart';

import '../models/consumer_right.dart';
import '../models/right_category.dart';
import '../theme/app_theme.dart';
import 'right_detail_screen.dart';

class RightsScreen extends StatelessWidget {
  const RightsScreen({super.key});

  void _openRightDetail(BuildContext context, ConsumerRight right) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => RightDetailScreen(right: right),
      ),
    );
  }

  void _showCategoryDetails(BuildContext context, RightCategory category) {
    final textTheme = Theme.of(context).textTheme;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadii.xl)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.sm + 2),
                      decoration: BoxDecoration(
                        color: AppColors.emeraldSoft,
                        borderRadius: BorderRadius.circular(AppRadii.md),
                      ),
                      child: Icon(
                        category.icon,
                        color: AppColors.emerald,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Text(
                        category.title,
                        style: textTheme.titleLarge,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm + 4),
                Text(category.description, style: textTheme.bodyMedium),
                const SizedBox(height: AppSpacing.md),
                Text('Key Protections', style: textTheme.labelLarge),
                const SizedBox(height: AppSpacing.sm),
                for (final point in category.highlights) ...[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 2),
                        child: Icon(
                          Icons.check_circle_outline_rounded,
                          color: AppColors.emerald,
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(point, style: textTheme.bodyMedium),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                ],
                const SizedBox(height: AppSpacing.sm),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => Navigator.of(sheetContext).pop(),
                    child: const Text('Got it'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: AppSpacing.screenPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Know Your Rights', style: textTheme.headlineMedium),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Tap any consumer right to read its meaning, real-life example, and practical uses.',
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.lg),

          // Categories section
          Text('Categories', style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm + 4),
          for (var i = 0; i < consumerCategories.length; i++) ...[
            _CategoryCard(
              category: consumerCategories[i],
              onTap: () => _showCategoryDetails(context, consumerCategories[i]),
            ),
            if (i < consumerCategories.length - 1)
              const SizedBox(height: AppSpacing.sm + 4),
          ],
          const SizedBox(height: AppSpacing.lg),

          // Core consumer rights with detailed explanations
          Text('Core Consumer Rights', style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm + 4),
          for (var i = 0; i < consumerRights.length; i++) ...[
            _ConsumerRightCard(
              right: consumerRights[i],
              onTap: () => _openRightDetail(context, consumerRights[i]),
            ),
            if (i < consumerRights.length - 1)
              const SizedBox(height: AppSpacing.sm + 4),
          ],
          const SizedBox(height: AppSpacing.md),
        ],
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.category,
    required this.onTap,
  });

  final RightCategory category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: AppSpacing.cardPadding,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.sm + 4),
                decoration: BoxDecoration(
                  color: AppColors.emeraldSoft,
                  borderRadius: BorderRadius.circular(AppRadii.md),
                ),
                child: Icon(
                  category.icon,
                  color: AppColors.emerald,
                  size: 24,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(category.title, style: textTheme.titleMedium),
                    const SizedBox(height: AppSpacing.xs),
                    Text(category.description, style: textTheme.bodyMedium),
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
      ),
    );
  }
}

class _ConsumerRightCard extends StatelessWidget {
  const _ConsumerRightCard({
    required this.right,
    required this.onTap,
  });

  final ConsumerRight right;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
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
                child: Icon(
                  right.icon,
                  color: AppColors.emerald,
                  size: 22,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(right.title, style: textTheme.titleMedium),
                    const SizedBox(height: AppSpacing.xs),
                    Text(right.shortDescription, style: textTheme.bodyMedium),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Tap for meaning & real-life example',
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.emeraldDark,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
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
      ),
    );
  }
}
