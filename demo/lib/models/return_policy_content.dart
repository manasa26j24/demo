import 'package:material_ui/material_ui.dart';

/// Explains one core post-purchase policy (return, replacement, or refund).
class PolicyTopic {
  const PolicyTopic({
    required this.id,
    required this.title,
    required this.icon,
    required this.summary,
    required this.whenItApplies,
    required this.example,
    required this.keyPoints,
  });

  final String id;
  final String title;
  final IconData icon;
  final String summary;
  final String whenItApplies;
  final String example;
  final List<String> keyPoints;
}

const String policyOutcomeDisclaimer =
    'Actual outcomes depend on applicable consumer protection laws, local regulations, the type of product or service, and the seller’s stated terms and conditions. Always check policy details before purchasing.';

const List<PolicyTopic> returnPolicyTopics = [
  PolicyTopic(
    id: 'returns',
    title: 'Returns',
    icon: Icons.assignment_return_outlined,
    summary:
        'A return lets you send back an eligible product to the store or seller within an allowed window, usually when it is unused and in original condition.',
    whenItApplies: 'Unused items, wrong fit, or changed mind within the return window.',
    example:
        'You buy a shirt online that does not fit. Because the store offers a 14-day return policy for unworn items with tags attached, you initiate a return within 5 days and keep all original packaging.',
    keyPoints: [
      'Check the exact return deadline (e.g., 7, 14, or 30 days from delivery).',
      'Some categories—such as perishable food, opened hygiene items, custom goods, or final-sale items—may be non-returnable under seller terms.',
      'Return shipping or pickup charges may apply depending on the seller’s stated policy.',
    ],
  ),
  PolicyTopic(
    id: 'replacements',
    title: 'Replacements',
    icon: Icons.swap_horiz_rounded,
    summary:
        'A replacement exchanges a defective, damaged, expired, or wrong item for a working or correct version of the same product.',
    whenItApplies: 'Damaged, defective, expired, or wrong item delivered.',
    example:
        'A pair of wireless earbuds arrives with one non-working side. Under the seller’s 7-day replacement window, you submit a photo/video of the issue and receive a brand-new working pair.',
    keyPoints: [
      'Report damaged or wrong items as early as possible with clear unboxing or defect photos.',
      'Keep accessories, cables, manuals, and the original box to avoid rejection during inspection.',
      'If the item is out of stock, the seller may offer a refund or alternative under applicable rules.',
    ],
  ),
  PolicyTopic(
    id: 'refunds',
    title: 'Refunds',
    icon: Icons.payments_outlined,
    summary:
        'A refund returns the amount you paid—either to your original payment method, bank account, or as store credit—once a claim is approved.',
    whenItApplies: 'Approved cancellations, undelivered orders, or eligible returns.',
    example:
        'An order you paid for by debit card is cancelled because the seller ran out of stock. Once approved, the refund is processed back to your card within the stated bank timeline.',
    keyPoints: [
      'Confirm whether the seller issues cash/bank refunds or store credit before buying.',
      'Processing times vary (commonly several business days depending on the bank or payment provider).',
      'Always save the refund reference number until the credit appears on your statement.',
    ],
  ),
];

const List<String> policyClaimChecklist = [
  'Check the seller’s exact return, replacement, or cancellation window',
  'Verify whether the item is eligible or marked non-returnable / final sale',
  'Keep original bill, packaging, tags, and accessories intact',
  'Take clear photos or video of any defect before returning the item',
];
