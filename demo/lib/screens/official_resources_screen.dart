import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/official_resources.dart';
import '../theme/app_theme.dart';
import '../widgets/bookmark_button.dart';
import '../widgets/complete_guide_button.dart';
import '../widgets/responsive_container.dart';

/// Displays verified official Indian consumer complaint resources and clearly
/// distinguishes general legal information from legal advice.
class OfficialResourcesScreen extends StatelessWidget {
  const OfficialResourcesScreen({super.key});

  Future<void> _copyValue(
    BuildContext context,
    String label,
    String value,
  ) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('Copied $label: $value')),
      );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Official India Resources'),
        actions: const [
          BookmarkIconButton(itemId: 'official-resources', isRight: false),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(),
        ),
      ),
      body: SafeArea(
        child: ResponsiveContainer(
          child: SingleChildScrollView(
          padding: AppSpacing.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Emerald hero banner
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
                          padding: const EdgeInsets.all(AppSpacing.sm + 2),
                          decoration: BoxDecoration(
                            color: AppColors.white.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(AppRadii.md),
                          ),
                          child: const Icon(
                            Icons.account_balance_outlined,
                            color: AppColors.white,
                            size: 24,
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
                              'Verified Links',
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
                      'Official Indian Consumer Portals & Helplines',
                      style: textTheme.headlineMedium?.copyWith(
                        color: AppColors.white,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Verified Government of India and RBI channels for filing grievances, reporting scams, and checking official rules.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.white.withValues(alpha: 0.92),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),

              // Legal Information vs. Legal Advice card
              Card(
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
                            child: const Icon(
                              Icons.balance_outlined,
                              color: AppColors.emerald,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm + 4),
                          Expanded(
                            child: Text(
                              'Legal Information vs. Legal Advice',
                              style: textTheme.titleMedium,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm + 4),
                      _DistinctionBox(
                        title: 'Legal Information (What This App Provides)',
                        body: legalInformationSummary,
                        isHighlighted: true,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      _DistinctionBox(
                        title: 'Legal Advice (Not Provided Here)',
                        body: legalAdviceSummary,
                        isHighlighted: false,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),

              // Verified resource cards
              Text(
                'Verified Complaint Resources',
                style: textTheme.titleMedium,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Tap any website link or contact number to copy it quickly.',
                style: textTheme.bodySmall,
              ),
              const SizedBox(height: AppSpacing.sm + 4),
              for (var i = 0; i < officialIndianResources.length; i++) ...[
                _ResourceCard(
                  resource: officialIndianResources[i],
                  onCopy: (label, value) => _copyValue(context, label, value),
                ),
                if (i < officialIndianResources.length - 1)
                  const SizedBox(height: AppSpacing.md),
              ],
              const SizedBox(height: AppSpacing.lg),

              // Domain verification safety note
              Container(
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
                      Icons.verified_outlined,
                      color: AppColors.emeraldDark,
                      size: 20,
                    ),
                    const SizedBox(width: AppSpacing.sm + 4),
                    Expanded(
                      child: Text(
                        officialDomainNote,
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              const CompleteGuideCard(guideId: 'official-resources'),
              const SizedBox(height: AppSpacing.md),
            ],
          ),
        ),
      ),
    ),
    );
  }
}

class _DistinctionBox extends StatelessWidget {
  const _DistinctionBox({
    required this.title,
    required this.body,
    required this.isHighlighted,
  });

  final String title;
  final String body;
  final bool isHighlighted;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.sm + 4),
      decoration: BoxDecoration(
        color: isHighlighted ? AppColors.emeraldSoft : AppColors.surfaceSubtle,
        borderRadius: BorderRadius.circular(AppRadii.md),
        border: Border.all(
          color: isHighlighted ? AppColors.emeraldLight : AppColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: textTheme.bodySmall?.copyWith(
              color: isHighlighted
                  ? AppColors.emeraldDark
                  : AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            body,
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _ResourceCard extends StatelessWidget {
  const _ResourceCard({
    required this.resource,
    required this.onCopy,
  });

  final OfficialResource resource;
  final void Function(String label, String value) onCopy;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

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
                  child: Icon(
                    resource.icon,
                    color: AppColors.emerald,
                    size: 22,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm + 4),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(resource.name, style: textTheme.titleMedium),
                      const SizedBox(height: 2),
                      Text(resource.authority, style: textTheme.bodySmall),
                    ],
                  ),
                ),
                const Icon(
                  Icons.verified_rounded,
                  color: AppColors.emerald,
                  size: 18,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm + 4),
            Text(resource.purpose, style: textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'When to use: ${resource.whenToUse}',
              style: textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.sm + 4),

            // Official website copy tile
            InkWell(
              borderRadius: BorderRadius.circular(AppRadii.md),
              onTap: () => onCopy('website', resource.websiteUrl),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm + 4,
                  vertical: AppSpacing.sm + 2,
                ),
                decoration: BoxDecoration(
                  color: AppColors.emeraldSoft,
                  borderRadius: BorderRadius.circular(AppRadii.md),
                  border: Border.all(color: AppColors.emeraldLight),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.language_rounded,
                      color: AppColors.emeraldDark,
                      size: 18,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        resource.websiteUrl,
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.emeraldDark,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.copy_rounded,
                      color: AppColors.emeraldDark,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ),

            // Verified contacts
            if (resource.contacts.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.sm),
              for (final contact in resource.contacts) ...[
                InkWell(
                  borderRadius: BorderRadius.circular(AppRadii.md),
                  onTap: () => onCopy(contact.label, contact.value),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xs,
                      vertical: AppSpacing.xs + 2,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          contact.icon,
                          color: AppColors.emerald,
                          size: 18,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(
                            contact.label,
                            style: textTheme.bodySmall,
                          ),
                        ),
                        Text(
                          contact.value,
                          style: textTheme.labelLarge?.copyWith(
                            fontSize: 13,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xs + 2),
                        const Icon(
                          Icons.copy_rounded,
                          color: AppColors.textMuted,
                          size: 15,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],

            if (resource.timings != null) ...[
              const SizedBox(height: AppSpacing.xs + 2),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.schedule_outlined,
                    color: AppColors.textMuted,
                    size: 16,
                  ),
                  const SizedBox(width: AppSpacing.xs + 2),
                  Expanded(
                    child: Text(
                      resource.timings!,
                      style: textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
