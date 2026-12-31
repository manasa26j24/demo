import 'package:material_ui/material_ui.dart';

import '../models/consumer_responsibility.dart';
import '../models/consumer_right.dart';
import '../models/guide_content.dart';
import '../models/real_life_example.dart';
import '../models/right_category.dart';
import '../models/search_entry.dart';
import '../theme/app_theme.dart';
import '../widgets/responsive_container.dart';
import '../widgets/state_feedback.dart';
import 'advertising_guide_screen.dart';
import 'guide_detail_screen.dart';
import 'official_resources_screen.dart';
import 'online_safety_screen.dart';
import 'return_policy_screen.dart';
import 'right_detail_screen.dart';
import 'warranty_guide_screen.dart';

/// Unified offline search across consumer rights, legal topics, guides,
/// categories, responsibilities, and real-life examples.
class SearchScreen extends StatefulWidget {
  const SearchScreen({
    super.key,
    this.indexLoader,
  });

  /// Optional override used to test loading and error recovery paths.
  final Future<List<SearchEntry>> Function()? indexLoader;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  List<SearchEntry> _allEntries = const [];
  bool _isLoading = false;
  String? _searchError;
  SearchEntryType? _selectedType;
  String _query = '';

  static const _suggestedKeywords = [
    'safety',
    'refund',
    'warranty',
    'billing',
    'complaint',
    '1915',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.indexLoader != null) {
      _loadIndexAsync();
    } else {
      _loadIndexSync();
    }
  }

  void _loadIndexSync() {
    try {
      _allEntries = buildSearchIndex();
      _searchError = null;
      _isLoading = false;
    } catch (_) {
      _allEntries = const [];
      _searchError =
          'We couldn’t load the search index right now. Please try again.';
      _isLoading = false;
    }
  }

  Future<void> _loadIndexAsync() async {
    setState(() {
      _isLoading = true;
      _searchError = null;
    });
    try {
      final entries = widget.indexLoader != null
          ? await widget.indexLoader!()
          : buildSearchIndex();
      if (!mounted) return;
      setState(() {
        _allEntries = entries;
        _isLoading = false;
        _searchError = null;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _allEntries = const [];
        _isLoading = false;
        _searchError =
            'We couldn’t load search results right now. Please retry.';
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _applyQuery(String value) {
    setState(() {
      _query = value;
    });
  }

  void _clearSearch() {
    _controller.clear();
    setState(() {
      _query = '';
      _selectedType = null;
    });
  }

  void _openEntry(SearchEntry entry) {
    switch (entry.destination) {
      case SearchDestination.rightDetail:
        final right = entry.payload! as ConsumerRight;
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => RightDetailScreen(right: right),
          ),
        );
      case SearchDestination.guideDetail:
        final guide = entry.payload! as GuideItem;
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => GuideDetailScreen(guide: guide),
          ),
        );
      case SearchDestination.onlineSafety:
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const OnlineSafetyScreen()),
        );
      case SearchDestination.returnPolicy:
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const ReturnPolicyScreen()),
        );
      case SearchDestination.warrantyGuide:
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const WarrantyGuideScreen()),
        );
      case SearchDestination.advertisingGuide:
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => const AdvertisingGuideScreen(),
          ),
        );
      case SearchDestination.officialResources:
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => const OfficialResourcesScreen(),
          ),
        );
      case SearchDestination.categorySheet:
        _showInfoSheet(
          title: (entry.payload! as RightCategory).title,
          icon: entry.icon,
          summary: (entry.payload! as RightCategory).description,
          heading: 'Key Protections',
          bullets: (entry.payload! as RightCategory).highlights,
        );
      case SearchDestination.responsibilitySheet:
        final item = entry.payload! as ConsumerResponsibility;
        _showInfoSheet(
          title: item.title,
          icon: item.icon,
          summary: '${item.summary}\n\nExample: ${item.example}',
          heading: 'Quick Checklist',
          bullets: item.checklist,
        );
      case SearchDestination.exampleSheet:
        final example = entry.payload! as RealLifeExample;
        _showInfoSheet(
          title: example.title,
          icon: example.category.icon,
          summary: '${example.situation}\n\n${example.explanation}',
          heading: 'What You Should Do',
          bullets: example.whatToDo,
        );
    }
  }

  void _showInfoSheet({
    required String title,
    required IconData icon,
    required String summary,
    required String heading,
    required List<String> bullets,
  }) {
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
                        child: Icon(icon, color: AppColors.emerald, size: 22),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Text(title, style: textTheme.titleLarge),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm + 4),
                  Flexible(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(summary, style: textTheme.bodyMedium),
                          const SizedBox(height: AppSpacing.md),
                          Text(heading, style: textTheme.labelLarge),
                          const SizedBox(height: AppSpacing.sm),
                          for (final bullet in bullets) ...[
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
                                    bullet,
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
                      child: const Text('Close'),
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

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final results = filterSearchEntries(
      entries: _allEntries,
      query: _query,
      typeFilter: _selectedType,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(),
        ),
      ),
      body: SafeArea(
        child: ResponsiveContainer(
          child: Padding(
            padding: AppSpacing.screenPadding,
            child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Search input
              TextField(
                controller: _controller,
                autofocus: true,
                onChanged: _applyQuery,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: 'Search rights, legal topics, or guides...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _query.isNotEmpty
                      ? IconButton(
                          tooltip: 'Clear search',
                          icon: const Icon(Icons.close_rounded),
                          onPressed: _clearSearch,
                        )
                      : null,
                ),
              ),
              const SizedBox(height: AppSpacing.sm + 4),

              // Type filter chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ChoiceChip(
                      label: const Text('All'),
                      selected: _selectedType == null,
                      onSelected: (_) => setState(() => _selectedType = null),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    for (final type in SearchEntryType.values) ...[
                      ChoiceChip(
                        label: Text(type.label),
                        selected: _selectedType == type,
                        onSelected: (_) => setState(() => _selectedType = type),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),

              // Suggested keywords when query is empty
              if (_query.trim().isEmpty) ...[
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    for (final keyword in _suggestedKeywords)
                      ActionChip(
                        label: Text(keyword),
                        onPressed: () {
                          _controller.text = keyword;
                          _applyQuery(keyword);
                        },
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
              ],

              // Results count
              Text(
                _query.trim().isEmpty
                    ? 'Showing ${results.length} topics'
                    : '${results.length} ${results.length == 1 ? 'result' : 'results'} found',
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.emeraldDark,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),

              // Results list, loading indicator, error state, or empty state
              Expanded(
                child: _isLoading
                    ? const LoadingStateCard(
                        message: 'Loading search results...',
                      )
                    : _searchError != null
                        ? ErrorStateCard(
                            title: 'Search Unavailable',
                            message: _searchError!,
                            onRetry: _loadIndexAsync,
                            retryLabel: 'Retry Search',
                          )
                        : results.isEmpty
                            ? _EmptyResultsState(
                                query: _query.trim(),
                                onClear: _clearSearch,
                              )
                            : ListView.separated(
                                itemCount: results.length,
                                separatorBuilder: (_, _) =>
                                    const SizedBox(height: AppSpacing.sm + 4),
                                itemBuilder: (context, index) {
                                  final entry = results[index];
                                  return _SearchResultCard(
                                    entry: entry,
                                    onTap: () => _openEntry(entry),
                                  );
                                },
                              ),
              ),
            ],
          ),
        ),
      ),
    ),
    );
  }
}

class _SearchResultCard extends StatelessWidget {
  const _SearchResultCard({
    required this.entry,
    required this.onTap,
  });

  final SearchEntry entry;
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
                child: Icon(entry.icon, color: AppColors.emerald, size: 22),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.type.label,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.emeraldDark,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(entry.title, style: textTheme.titleMedium),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      entry.subtitle,
                      style: textTheme.bodyMedium,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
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

class _EmptyResultsState extends StatelessWidget {
  const _EmptyResultsState({
    required this.query,
    required this.onClear,
  });

  final String query;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Center(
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
                  Icons.search_off_rounded,
                  color: AppColors.emerald,
                  size: 32,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'No results found',
                style: textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                query.isEmpty
                    ? 'Try a different filter or keyword.'
                    : 'We couldn’t find any rights, legal topics, or guides matching "$query". Try a shorter or different keyword.',
                style: textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.md),
              FilledButton(
                onPressed: onClear,
                child: const Text('Clear Search'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
