import 'package:material_ui/material_ui.dart';

import '../models/consumer_responsibility.dart';
import '../models/consumer_right.dart';
import '../models/real_life_example.dart';
import '../models/right_category.dart';
import '../theme/app_theme.dart';
import 'right_detail_screen.dart';

class RightsScreen extends StatefulWidget {
  const RightsScreen({super.key});

  @override
  State<RightsScreen> createState() => _RightsScreenState();
}

class _RightsScreenState extends State<RightsScreen> {
  ExampleCategory? _selectedCategory;

  ConsumerRight? _findRightById(String id) {
    for (final right in consumerRights) {
      if (right.id == id) return right;
    }
    return null;
  }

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

  void _showResponsibilityDetails(
    BuildContext context,
    ConsumerResponsibility item,
  ) {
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
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.85,
            ),
            child: Padding(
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
                          item.icon,
                          color: AppColors.emerald,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Text(item.title, style: textTheme.titleLarge),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm + 4),
                  Flexible(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.summary, style: textTheme.bodyMedium),
                          const SizedBox(height: AppSpacing.md),
                          Text('Why It Matters', style: textTheme.labelLarge),
                          const SizedBox(height: AppSpacing.xs),
                          Text(item.whyItMatters, style: textTheme.bodyMedium),
                          const SizedBox(height: AppSpacing.md),
                          Text('Simple Example', style: textTheme.labelLarge),
                          const SizedBox(height: AppSpacing.xs),
                          Text(item.example, style: textTheme.bodyMedium),
                          const SizedBox(height: AppSpacing.md),
                          Text('Quick Checklist', style: textTheme.labelLarge),
                          const SizedBox(height: AppSpacing.sm),
                          for (final point in item.checklist) ...[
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
                                  child: Text(
                                    point,
                                    style: textTheme.bodyMedium?.copyWith(
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.sm),
                          ],
                        ],
                      ),
                    ),
                  ),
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
          ),
        );
      },
    );
  }

  void _showExampleSteps(BuildContext context, RealLifeExample example) {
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
                        example.category.icon,
                        color: AppColors.emerald,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Text(example.title, style: textTheme.titleLarge),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm + 4),
                Text(example.situation, style: textTheme.bodyMedium),
                const SizedBox(height: AppSpacing.md),
                Text('Why Your Rights Apply', style: textTheme.labelLarge),
                const SizedBox(height: AppSpacing.xs),
                Text(example.explanation, style: textTheme.bodyMedium),
                const SizedBox(height: AppSpacing.md),
                Text('What You Should Do', style: textTheme.labelLarge),
                const SizedBox(height: AppSpacing.sm),
                for (var i = 0; i < example.whatToDo.length; i++) ...[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 22,
                        height: 22,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.emeraldSoft,
                          borderRadius: BorderRadius.circular(AppRadii.sm),
                        ),
                        child: Text(
                          '${i + 1}',
                          style: textTheme.labelLarge?.copyWith(
                            fontSize: 12,
                            color: AppColors.emeraldDark,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          example.whatToDo[i],
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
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
                    child: const Text('Close'),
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
    final filteredExamples = _selectedCategory == null
        ? realLifeExamples
        : realLifeExamples
            .where((example) => example.category == _selectedCategory)
            .toList();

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
          const SizedBox(height: AppSpacing.lg),

          // Real-life examples section
          Text('Real-Life Examples', style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'See how consumer rights apply to defective products, billing errors, and everyday problems.',
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.sm + 4),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                ChoiceChip(
                  label: const Text('All'),
                  selected: _selectedCategory == null,
                  onSelected: (_) => setState(() => _selectedCategory = null),
                ),
                const SizedBox(width: AppSpacing.sm),
                for (final category in ExampleCategory.values) ...[
                  ChoiceChip(
                    label: Text(category.label),
                    selected: _selectedCategory == category,
                    onSelected: (_) =>
                        setState(() => _selectedCategory = category),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                ],
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm + 4),
          for (var i = 0; i < filteredExamples.length; i++) ...[
            _RealLifeExampleCard(
              example: filteredExamples[i],
              relevantRights: filteredExamples[i]
                  .relevantRightIds
                  .map(_findRightById)
                  .whereType<ConsumerRight>()
                  .toList(),
              onOpenRight: (right) => _openRightDetail(context, right),
              onShowSteps: () =>
                  _showExampleSteps(context, filteredExamples[i]),
            ),
            if (i < filteredExamples.length - 1)
              const SizedBox(height: AppSpacing.sm + 4),
          ],
          const SizedBox(height: AppSpacing.lg),

          // Consumer responsibilities section
          Text('Consumer Responsibilities', style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Smart habits like checking bills, reading labels, and knowing return policies help protect you every day.',
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.sm + 4),
          for (var i = 0; i < consumerResponsibilities.length; i++) ...[
            _ResponsibilityCard(
              item: consumerResponsibilities[i],
              onTap: () => _showResponsibilityDetails(
                context,
                consumerResponsibilities[i],
              ),
            ),
            if (i < consumerResponsibilities.length - 1)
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

class _RealLifeExampleCard extends StatelessWidget {
  const _RealLifeExampleCard({
    required this.example,
    required this.relevantRights,
    required this.onOpenRight,
    required this.onShowSteps,
  });

  final RealLifeExample example;
  final List<ConsumerRight> relevantRights;
  final ValueChanged<ConsumerRight> onOpenRight;
  final VoidCallback onShowSteps;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onShowSteps,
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
                      example.category.icon,
                      color: AppColors.emerald,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm + 4),
                  Expanded(
                    child: Text(
                      example.category.label,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.emeraldDark,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm + 4),
              Text(example.title, style: textTheme.titleMedium),
              const SizedBox(height: AppSpacing.xs),
              Text(example.situation, style: textTheme.bodyMedium),
              const SizedBox(height: AppSpacing.sm + 4),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.sm + 4),
                decoration: BoxDecoration(
                  color: AppColors.surfaceSubtle,
                  borderRadius: BorderRadius.circular(AppRadii.md),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Relevant Rights & Why They Apply',
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(example.explanation, style: textTheme.bodyMedium),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.sm + 4),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  for (final right in relevantRights)
                    ActionChip(
                      label: Text(right.title),
                      onPressed: () => onOpenRight(right),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: onShowSteps,
                  icon: const Icon(Icons.checklist_rounded, size: 18),
                  label: const Text('What to do'),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.emeraldDark,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ResponsibilityCard extends StatelessWidget {
  const _ResponsibilityCard({
    required this.item,
    required this.onTap,
  });

  final ConsumerResponsibility item;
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
                    child: Icon(
                      item.icon,
                      color: AppColors.emerald,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.title, style: textTheme.titleMedium),
                        const SizedBox(height: AppSpacing.xs),
                        Text(item.summary, style: textTheme.bodyMedium),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: AppColors.textMuted,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm + 4),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.sm + 4),
                decoration: BoxDecoration(
                  color: AppColors.emeraldSoft,
                  borderRadius: BorderRadius.circular(AppRadii.md),
                  border: Border.all(color: AppColors.emeraldLight),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Example',
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.emeraldDark,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      item.example,
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
