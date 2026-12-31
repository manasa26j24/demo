import 'package:material_ui/material_ui.dart';

import '../models/consumer_right.dart';
import '../models/guide_content.dart';
import '../models/right_category.dart';
import '../services/app_settings_store.dart';
import '../theme/app_theme.dart';
import 'guide_detail_screen.dart';
import 'right_detail_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onNavigate,
  });

  final ValueChanged<int> onNavigate;

  static const _popularRightIds = [
    'safety',
    'information',
    'choose',
    'redressal',
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final popularRights = consumerRights
        .where((r) => _popularRightIds.contains(r.id))
        .toList();

    return SingleChildScrollView(
      padding: AppSpacing.screenPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Welcoming hero card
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.sm),
                      decoration: BoxDecoration(
                        color: AppColors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(AppRadii.md),
                      ),
                      child: const Icon(
                        Icons.verified_user_outlined,
                        color: AppColors.white,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Flexible(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm + 4,
                          vertical: AppSpacing.xs + 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.white.withValues(alpha: 0.18),
                          borderRadius: AppRadii.pill,
                        ),
                        child: const Text(
                          'Consumer Guide',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Hello! Know Your Consumer Rights',
                  style: textTheme.headlineMedium?.copyWith(
                    color: AppColors.white,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs + 2),
                Text(
                  'Clear, practical guidance to help you shop safely, recognize unfair practices, and stand up for fair treatment.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.white.withValues(alpha: 0.92),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                FilledButton.icon(
                  onPressed: () => onNavigate(1),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.white,
                    foregroundColor: AppColors.emeraldDark,
                  ),
                  icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                  label: const Text('Explore Rights'),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          // Quick search bar card
          Card(
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const SearchScreen()),
                );
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.sm + 4,
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.search_rounded,
                      color: AppColors.emerald,
                      size: 20,
                    ),
                    const SizedBox(width: AppSpacing.sm + 4),
                    Expanded(
                      child: Text(
                        'Search rights, legal topics, or guides...',
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.textMuted,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // Quick-access features (adapts columns and card height to screen width)
          Text('Quick Access', style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm + 4),
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 560;
              final textScale = MediaQuery.textScalerOf(context).scale(1.0);
              final cardExtent = (128.0 * textScale).clamp(124.0, 168.0);
              return GridView(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isWide ? 4 : 2,
                  mainAxisSpacing: AppSpacing.sm + 4,
                  crossAxisSpacing: AppSpacing.sm + 4,
                  mainAxisExtent: cardExtent,
                ),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _QuickAccessCard(
                    icon: Icons.gavel_outlined,
                    title: 'Rights',
                    subtitle: 'Core protections',
                    onTap: () => onNavigate(1),
                  ),
                  _QuickAccessCard(
                    icon: Icons.menu_book_outlined,
                    title: 'Guides',
                    subtitle: 'Step-by-step help',
                    onTap: () => onNavigate(2),
                  ),
                  _QuickAccessCard(
                    icon: Icons.quiz_outlined,
                    title: 'Quiz',
                    subtitle: 'Test knowledge',
                    onTap: () => onNavigate(3),
                  ),
                  _QuickAccessCard(
                    icon: Icons.bookmark_outline,
                    title: 'Bookmarks',
                    subtitle: 'Saved items',
                    onTap: () => onNavigate(4),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: AppSpacing.lg),

          // Categories
          _SectionHeader(
            title: 'Categories',
            actionLabel: 'See all',
            onAction: () => onNavigate(1),
          ),
          const SizedBox(height: AppSpacing.sm),
          for (var i = 0; i < consumerCategories.length; i++) ...[
            _RightCard(
              icon: consumerCategories[i].icon,
              title: consumerCategories[i].title,
              summary: consumerCategories[i].description,
              onTap: () => onNavigate(1),
            ),
            if (i < consumerCategories.length - 1)
              const SizedBox(height: AppSpacing.sm + 4),
          ],
          const SizedBox(height: AppSpacing.lg),

          // Popular consumer rights
          _SectionHeader(
            title: 'Popular Consumer Rights',
            actionLabel: 'See all',
            onAction: () => onNavigate(1),
          ),
          const SizedBox(height: AppSpacing.sm),
          for (var i = 0; i < popularRights.length; i++) ...[
            _RightCard(
              icon: popularRights[i].icon,
              title: popularRights[i].title,
              summary: popularRights[i].shortDescription,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => RightDetailScreen(right: popularRights[i]),
                  ),
                );
              },
            ),
            if (i < popularRights.length - 1)
              const SizedBox(height: AppSpacing.sm + 4),
          ],
          const SizedBox(height: AppSpacing.lg),

          // Useful guides
          _SectionHeader(
            title: 'Useful Guides',
            actionLabel: 'See all',
            onAction: () => onNavigate(2),
          ),
          const SizedBox(height: AppSpacing.sm),
          for (var i = 0; i < guideItems.length; i++) ...[
            _GuideCard(
              icon: guideItems[i].icon,
              title: guideItems[i].title,
              readTime: guideItems[i].readTime,
              summary: guideItems[i].summary,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => GuideDetailScreen(guide: guideItems[i]),
                  ),
                );
              },
            ),
            if (i < guideItems.length - 1)
              const SizedBox(height: AppSpacing.sm + 4),
          ],
          const SizedBox(height: AppSpacing.lg),

          // Friendly daily tip card (controlled by Profile > App Settings)
          ListenableBuilder(
            listenable: AppSettingsStore.instance,
            builder: (context, _) {
              if (!AppSettingsStore.instance.showHomeTip) {
                return const SizedBox.shrink();
              }
              return Container(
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
                      Icons.lightbulb_outline_rounded,
                      color: AppColors.emeraldDark,
                      size: 22,
                    ),
                    const SizedBox(width: AppSpacing.sm + 4),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Consumer Tip',
                            style: textTheme.labelLarge?.copyWith(
                              color: AppColors.emeraldDark,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            'Always keep bills, invoices, and warranty cards safe—they make returns and complaints much faster.',
                            style: textTheme.bodyMedium?.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: AppSpacing.md),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Expanded(
          child: Text(title, style: textTheme.titleMedium),
        ),
        TextButton(
          onPressed: onAction,
          style: TextButton.styleFrom(
            foregroundColor: AppColors.emeraldDark,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(actionLabel),
        ),
      ],
    );
  }
}

class _QuickAccessCard extends StatelessWidget {
  const _QuickAccessCard({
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

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: AppSpacing.cardPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.sm),
                decoration: BoxDecoration(
                  color: AppColors.emeraldSoft,
                  borderRadius: BorderRadius.circular(AppRadii.md),
                ),
                child: Icon(icon, color: AppColors.emerald, size: 20),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: textTheme.titleMedium?.copyWith(fontSize: 15),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    subtitle,
                    style: textTheme.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RightCard extends StatelessWidget {
  const _RightCard({
    required this.icon,
    required this.title,
    required this.summary,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String summary;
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
                child: Icon(icon, color: AppColors.emerald, size: 22),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: textTheme.titleMedium),
                    const SizedBox(height: AppSpacing.xs),
                    Text(summary, style: textTheme.bodyMedium),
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

class _GuideCard extends StatelessWidget {
  const _GuideCard({
    required this.icon,
    required this.title,
    required this.readTime,
    required this.summary,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String readTime;
  final String summary;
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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    decoration: BoxDecoration(
                      color: AppColors.emeraldSoft,
                      borderRadius: BorderRadius.circular(AppRadii.md),
                    ),
                    child: Icon(icon, color: AppColors.emerald, size: 20),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Flexible(
                    child: Chip(
                      label: Text(
                        readTime,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm + 4),
              Text(title, style: textTheme.titleMedium),
              const SizedBox(height: AppSpacing.xs),
              Text(summary, style: textTheme.bodyMedium),
            ],
          ),
        ),
      ),
    );
  }
}
