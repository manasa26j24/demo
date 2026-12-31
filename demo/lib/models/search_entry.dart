import 'package:material_ui/material_ui.dart';

import 'advertising_content.dart';
import 'consumer_responsibility.dart';
import 'consumer_right.dart';
import 'guide_content.dart';
import 'official_resources.dart';
import 'online_safety_tip.dart';
import 'real_life_example.dart';
import 'return_policy_content.dart';
import 'right_category.dart';
import 'warranty_content.dart';

/// Broad groups used to filter search results cleanly.
enum SearchEntryType {
  right('Rights', Icons.gavel_outlined),
  legalTopic('Legal Topics', Icons.balance_outlined),
  guide('Guides', Icons.menu_book_outlined),
  example('Examples', Icons.lightbulb_outline_rounded);

  const SearchEntryType(this.label, this.icon);

  final String label;
  final IconData icon;
}

/// Identifies where tapping a search result should navigate.
enum SearchDestination {
  rightDetail,
  guideDetail,
  onlineSafety,
  returnPolicy,
  warrantyGuide,
  advertisingGuide,
  officialResources,
  categorySheet,
  exampleSheet,
  responsibilitySheet,
}

/// A single searchable record indexed from app content.
class SearchEntry {
  const SearchEntry({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
    required this.keywords,
    required this.icon,
    required this.destination,
    this.payload,
  });

  final String id;
  final SearchEntryType type;
  final String title;
  final String subtitle;
  final String keywords;
  final IconData icon;
  final SearchDestination destination;
  final Object? payload;

  /// Higher score means stronger relevance; 0 means no match.
  int matchScore(String normalizedQuery) {
    if (normalizedQuery.isEmpty) return 1;

    final titleLower = title.toLowerCase();
    final subtitleLower = subtitle.toLowerCase();
    final keywordsLower = keywords.toLowerCase();

    if (titleLower == normalizedQuery) return 100;
    if (titleLower.startsWith(normalizedQuery)) return 80;
    if (titleLower.contains(normalizedQuery)) return 60;
    if (subtitleLower.contains(normalizedQuery)) return 40;
    if (keywordsLower.contains(normalizedQuery)) return 25;

    final tokens = normalizedQuery
        .split(RegExp(r'\s+'))
        .where((token) => token.isNotEmpty)
        .toList();
    if (tokens.length > 1) {
      final combined = '$titleLower $subtitleLower $keywordsLower';
      if (tokens.every(combined.contains)) return 20;
    }

    return 0;
  }
}

/// Builds the complete offline search index across rights, legal topics,
/// guides, categories, responsibilities, and real-life examples.
List<SearchEntry> buildSearchIndex() {
  final entries = <SearchEntry>[
    for (final right in consumerRights)
      SearchEntry(
        id: 'right-${right.id}',
        type: SearchEntryType.right,
        title: right.title,
        subtitle: right.shortDescription,
        keywords:
            '${right.meaning} ${right.importance} ${right.realLifeExample} ${right.practicalApplications.join(' ')}',
        icon: right.icon,
        destination: SearchDestination.rightDetail,
        payload: right,
      ),
    for (final category in consumerCategories)
      SearchEntry(
        id: 'category-${category.id}',
        type: SearchEntryType.right,
        title: category.title,
        subtitle: category.description,
        keywords: 'category ${category.highlights.join(' ')}',
        icon: category.icon,
        destination: SearchDestination.categorySheet,
        payload: category,
      ),
    for (final item in consumerResponsibilities)
      SearchEntry(
        id: 'responsibility-${item.id}',
        type: SearchEntryType.legalTopic,
        title: item.title,
        subtitle: item.summary,
        keywords:
            'responsibility ${item.whyItMatters} ${item.example} ${item.checklist.join(' ')}',
        icon: item.icon,
        destination: SearchDestination.responsibilitySheet,
        payload: item,
      ),
    for (final guide in guideItems)
      SearchEntry(
        id: 'guide-${guide.id}',
        type: SearchEntryType.guide,
        title: guide.title,
        subtitle: guide.summary,
        keywords:
            'guide ${guide.readTime} ${guide.steps.map((s) => '${s.title} ${s.description}').join(' ')} ${guide.checklist.join(' ')}',
        icon: guide.icon,
        destination: SearchDestination.guideDetail,
        payload: guide,
      ),
    SearchEntry(
      id: 'topic-online-safety',
      type: SearchEntryType.legalTopic,
      title: 'Safe Online Shopping & Digital Payments',
      subtitle:
          'Spot suspicious sellers, avoid misleading offers, and protect digital payments.',
      keywords:
          'online safety scam seller phishing upi otp pin qr payment ${onlineSafetySections.map((s) => '${s.title} ${s.summary} ${s.tips.join(' ')}').join(' ')}',
      icon: Icons.shield_outlined,
      destination: SearchDestination.onlineSafety,
    ),
    SearchEntry(
      id: 'topic-return-policy',
      type: SearchEntryType.legalTopic,
      title: 'Refunds, Replacements & Returns',
      subtitle:
          'Understand return windows, replacements, refunds, and seller terms.',
      keywords:
          'policy return replacement refund ${returnPolicyTopics.map((t) => '${t.title} ${t.summary} ${t.example}').join(' ')}',
      icon: Icons.assignment_return_outlined,
      destination: SearchDestination.returnPolicy,
    ),
    SearchEntry(
      id: 'topic-warranties',
      type: SearchEntryType.legalTopic,
      title: 'Product Warranties & Claims',
      subtitle:
          'Warranty periods, proof of purchase, serial numbers, and claim steps.',
      keywords:
          'warranty guarantee proof of purchase invoice claim ${warrantyTopics.map((t) => '${t.title} ${t.summary} ${t.example}').join(' ')}',
      icon: Icons.verified_user_outlined,
      destination: SearchDestination.warrantyGuide,
    ),
    SearchEntry(
      id: 'topic-advertising',
      type: SearchEntryType.legalTopic,
      title: 'False Ads, Misleading Claims & Hidden Charges',
      subtitle:
          'Recognize deceptive ads, surprise fees, and how to report violations.',
      keywords:
          'false advertising misleading claims hidden charges fees report ${advertisingTopics.map((t) => '${t.title} ${t.summary} ${t.example}').join(' ')}',
      icon: Icons.campaign_outlined,
      destination: SearchDestination.advertisingGuide,
    ),
    SearchEntry(
      id: 'topic-official-resources',
      type: SearchEntryType.legalTopic,
      title: 'Official Indian Complaint Resources',
      subtitle:
          'Verified NCH (1915), e-Jagriti, DoCA/CCPA, Cyber Crime (1930), and RBI CMS (14448).',
      keywords:
          'india helpline portal legal information legal advice ${officialIndianResources.map((r) => '${r.name} ${r.websiteUrl} ${r.purpose} ${r.contacts.map((c) => c.value).join(' ')}').join(' ')}',
      icon: Icons.account_balance_outlined,
      destination: SearchDestination.officialResources,
    ),
    for (final example in realLifeExamples)
      SearchEntry(
        id: 'example-${example.id}',
        type: SearchEntryType.example,
        title: example.title,
        subtitle: example.situation,
        keywords:
            '${example.category.label} ${example.explanation} ${example.whatToDo.join(' ')}',
        icon: example.category.icon,
        destination: SearchDestination.exampleSheet,
        payload: example,
      ),
  ];

  return entries;
}

/// Filters and ranks search entries by query and optional type filter.
List<SearchEntry> filterSearchEntries({
  required List<SearchEntry> entries,
  required String query,
  SearchEntryType? typeFilter,
}) {
  final normalized = query.trim().toLowerCase();
  final scored = <(SearchEntry, int)>[];

  for (final entry in entries) {
    if (typeFilter != null && entry.type != typeFilter) continue;
    final score = entry.matchScore(normalized);
    if (score > 0) {
      scored.add((entry, score));
    }
  }

  scored.sort((a, b) => b.$2.compareTo(a.$2));
  return [for (final pair in scored) pair.$1];
}
