import 'package:material_ui/material_ui.dart';

import '../models/consumer_right.dart';
import '../models/guide_content.dart';
import '../services/bookmark_store.dart';
import '../theme/app_theme.dart';
import '../widgets/storage_error_banner.dart';
import 'advertising_guide_screen.dart';
import 'guide_detail_screen.dart';
import 'official_resources_screen.dart';
import 'online_safety_screen.dart';
import 'return_policy_screen.dart';
import 'right_detail_screen.dart';
import 'warranty_guide_screen.dart';

enum _BookmarkFilter { all, rights, guides }

class _SavedGuideEntry {
  const _SavedGuideEntry({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.builder,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final WidgetBuilder builder;
}

class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({
    super.key,
    required this.onExploreRights,
    required this.onExploreGuides,
  });

  final VoidCallback onExploreRights;
  final VoidCallback onExploreGuides;

  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  _BookmarkFilter _filter = _BookmarkFilter.all;

  List<_SavedGuideEntry> get _guideCatalog => [
        for (final guide in guideItems)
          _SavedGuideEntry(
            id: guide.id,
            title: guide.title,
            subtitle: guide.summary,
            icon: guide.icon,
            builder: (_) => GuideDetailScreen(guide: guide),
          ),
        _SavedGuideEntry(
          id: 'online-safety',
          title: 'Safe Online Shopping & Digital Payments',
          subtitle:
              'Spot suspicious sellers, misleading offers, and payment scams.',
          icon: Icons.shield_outlined,
          builder: (_) => const OnlineSafetyScreen(),
        ),
        _SavedGuideEntry(
          id: 'return-policy',
          title: 'Refunds, Replacements & Returns',
          subtitle:
              'Understand return windows, replacements, refunds, and seller terms.',
          icon: Icons.assignment_return_outlined,
          builder: (_) => const ReturnPolicyScreen(),
        ),
        _SavedGuideEntry(
          id: 'warranties',
          title: 'Product Warranties & Claims',
          subtitle:
              'Warranty periods, proof of purchase, and common claim steps.',
          icon: Icons.verified_user_outlined,
          builder: (_) => const WarrantyGuideScreen(),
        ),
        _SavedGuideEntry(
          id: 'advertising',
          title: 'False Ads & Hidden Charges',
          subtitle:
              'Spot misleading claims, surprise fees, and how to report violations.',
          icon: Icons.campaign_outlined,
          builder: (_) => const AdvertisingGuideScreen(),
        ),
        _SavedGuideEntry(
          id: 'official-resources',
          title: 'Official Indian Complaint Resources',
          subtitle:
              'Verified helplines, portals, and legal information vs. advice.',
          icon: Icons.account_balance_outlined,
          builder: (_) => const OfficialResourcesScreen(),
        ),
      ];

  @override
  Widget build(BuildContext context) {
    final store = BookmarkStore.instance;

    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final savedRights = consumerRights
            .where((right) => store.isRightBookmarked(right.id))
            .toList();
        final savedGuides = _guideCatalog
            .where((guide) => store.isGuideBookmarked(guide.id))
            .toList();

        if (savedRights.isEmpty && savedGuides.isEmpty) {
          return _EmptyBookmarksView(
            onExploreRights: widget.onExploreRights,
            onExploreGuides: widget.onExploreGuides,
          );
        }

        final showRights = _filter != _BookmarkFilter.guides &&
            savedRights.isNotEmpty;
        final showGuides = _filter != _BookmarkFilter.rights &&
            savedGuides.isNotEmpty;
        final textTheme = Theme.of(context).textTheme;

        return SingleChildScrollView(
          padding: AppSpacing.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const StorageErrorBanner(),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Saved Bookmarks', style: textTheme.headlineMedium),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          '${store.totalCount} saved locally for quick offline access',
                          style: textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () async {
                      await store.clearAll();
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          const SnackBar(content: Text('Cleared all bookmarks')),
                        );
                    },
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.emeraldDark,
                    ),
                    child: const Text('Clear all'),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm + 4),

              // Filter chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ChoiceChip(
                      label: Text('All (${store.totalCount})'),
                      selected: _filter == _BookmarkFilter.all,
                      onSelected: (_) =>
                          setState(() => _filter = _BookmarkFilter.all),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    ChoiceChip(
                      label: Text('Rights (${savedRights.length})'),
                      selected: _filter == _BookmarkFilter.rights,
                      onSelected: (_) =>
                          setState(() => _filter = _BookmarkFilter.rights),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    ChoiceChip(
                      label: Text('Guides (${savedGuides.length})'),
                      selected: _filter == _BookmarkFilter.guides,
                      onSelected: (_) =>
                          setState(() => _filter = _BookmarkFilter.guides),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),

              if (showRights) ...[
                Text('Saved Rights', style: textTheme.titleMedium),
                const SizedBox(height: AppSpacing.sm + 4),
                for (var i = 0; i < savedRights.length; i++) ...[
                  _SavedItemCard(
                    icon: savedRights[i].icon,
                    badge: 'Right',
                    title: savedRights[i].title,
                    subtitle: savedRights[i].shortDescription,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              RightDetailScreen(right: savedRights[i]),
                        ),
                      );
                    },
                    onRemove: () => store.toggleRight(savedRights[i].id),
                  ),
                  if (i < savedRights.length - 1)
                    const SizedBox(height: AppSpacing.sm + 4),
                ],
                const SizedBox(height: AppSpacing.lg),
              ],

              if (showGuides) ...[
                Text('Saved Guides', style: textTheme.titleMedium),
                const SizedBox(height: AppSpacing.sm + 4),
                for (var i = 0; i < savedGuides.length; i++) ...[
                  _SavedItemCard(
                    icon: savedGuides[i].icon,
                    badge: 'Guide',
                    title: savedGuides[i].title,
                    subtitle: savedGuides[i].subtitle,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: savedGuides[i].builder,
                        ),
                      );
                    },
                    onRemove: () => store.toggleGuide(savedGuides[i].id),
                  ),
                  if (i < savedGuides.length - 1)
                    const SizedBox(height: AppSpacing.sm + 4),
                ],
              ],

              if (!showRights && !showGuides)
                Card(
                  child: Padding(
                    padding: AppSpacing.cardPadding,
                    child: Text(
                      _filter == _BookmarkFilter.rights
                          ? 'No bookmarked rights yet.'
                          : 'No bookmarked guides yet.',
                      style: textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              const SizedBox(height: AppSpacing.md),
            ],
          ),
        );
      },
    );
  }
}

class _SavedItemCard extends StatelessWidget {
  const _SavedItemCard({
    required this.icon,
    required this.badge,
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.onRemove,
  });

  final IconData icon;
  final String badge;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final VoidCallback onRemove;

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
                    Text(
                      badge,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.emeraldDark,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(title, style: textTheme.titleMedium),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      subtitle,
                      style: textTheme.bodyMedium,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Remove bookmark',
                icon: const Icon(
                  Icons.bookmark_rounded,
                  color: AppColors.emerald,
                ),
                onPressed: onRemove,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyBookmarksView extends StatelessWidget {
  const _EmptyBookmarksView({
    required this.onExploreRights,
    required this.onExploreGuides,
  });

  final VoidCallback onExploreRights;
  final VoidCallback onExploreGuides;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: AppSpacing.screenPadding,
      child: Column(
        children: [
          const StorageErrorBanner(),
          Expanded(
            child: Center(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        decoration: BoxDecoration(
                          color: AppColors.emeraldSoft,
                          borderRadius: AppRadii.pill,
                        ),
                        child: const Icon(
                          Icons.bookmark_outline,
                          color: AppColors.emerald,
                          size: 32,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        'No Bookmarks Yet',
                        style: textTheme.titleLarge,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Save helpful rights summaries and guides here for quick offline access.',
                        style: textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Row(
                        children: [
                          Expanded(
                            child: FilledButton(
                              onPressed: onExploreRights,
                              child: const Text('Rights'),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: onExploreGuides,
                              child: const Text('Guides'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
