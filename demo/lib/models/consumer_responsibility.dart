import 'package:material_ui/material_ui.dart';

/// A practical consumer responsibility with a simple example and checklist.
class ConsumerResponsibility {
  const ConsumerResponsibility({
    required this.id,
    required this.title,
    required this.icon,
    required this.summary,
    required this.whyItMatters,
    required this.example,
    required this.checklist,
  });

  final String id;
  final String title;
  final IconData icon;
  final String summary;
  final String whyItMatters;
  final String example;
  final List<String> checklist;
}

const List<ConsumerResponsibility> consumerResponsibilities = [
  ConsumerResponsibility(
    id: 'check-bills',
    title: 'Check Bills & Receipts',
    icon: Icons.receipt_outlined,
    summary:
        'Verify item quantities, prices, discounts, and taxes before leaving the counter or finishing checkout.',
    whyItMatters:
        'A bill is your legal proof of purchase. Catching errors early makes refunds, exchanges, and warranty claims much faster.',
    example:
        'After buying groceries, you scan the receipt and notice a promotional item was billed at full price. Because you checked immediately, the cashier corrects the bill on the spot.',
    checklist: [
      'Confirm the quantity and unit price of every item on the bill.',
      'Check that advertised discounts and correct taxes were applied.',
      'Keep paper receipts or save digital invoices for warranties and returns.',
    ],
  ),
  ConsumerResponsibility(
    id: 'read-labels',
    title: 'Read Product Labels',
    icon: Icons.label_outline_rounded,
    summary:
        'Inspect ingredients, weights, manufacturing and expiry dates, safety marks, and usage warnings before buying.',
    whyItMatters:
        'Labels give essential health, safety, and pricing facts. Reading them helps avoid expired food, allergic reactions, and unsuitable products.',
    example:
        'Before picking up a jar of peanut butter or bottled medicine, you check the expiry date and allergen warning on the label and avoid a pack that is close to expiring.',
    checklist: [
      'Check manufacturing and expiry/best-before dates before adding items to your cart.',
      'Read ingredient lists, allergen warnings, and care or dosage instructions.',
      'Look for recognized quality and safety certification marks on appliances and helmets.',
    ],
  ),
  ConsumerResponsibility(
    id: 'return-policy',
    title: 'Return Policy Awareness',
    icon: Icons.assignment_return_outlined,
    summary:
        'Understand return windows, refund methods, exchange rules, and conditions before paying for a product or service.',
    whyItMatters:
        'Return rules vary widely between stores and online platforms. Knowing them upfront prevents surprises if an item does not fit, arrives damaged, or fails expectations.',
    example:
        'Before ordering a jacket online, you check that the seller allows a 7-day exchange only with original tags attached—so you try it on carefully and keep the tags until you decide to keep it.',
    checklist: [
      'Check whether the item is returnable, exchangeable, or marked final sale.',
      'Note the exact return window (e.g., 7, 14, or 30 days) and any shipping or restocking fees.',
      'Keep original packaging, tags, and accessories until you are sure you will keep the item.',
    ],
  ),
  ConsumerResponsibility(
    id: 'buy-safely',
    title: 'Shop Safely & Compare Honestly',
    icon: Icons.verified_outlined,
    summary:
        'Buy from trusted sellers, compare real features and total costs, and avoid suspicious offers.',
    whyItMatters:
        'Careful buying protects your money and personal data while encouraging businesses to maintain honest pricing and good quality.',
    example:
        'A website offers a flagship phone at half the normal price only by direct bank transfer. You check verified reviews and choose an authorized seller with buyer protection instead.',
    checklist: [
      'Verify seller ratings, contact details, and secure checkout indicators.',
      'Compare total prices including delivery, taxes, and service fees.',
      'Never share OTPs, PINs, or passwords to claim discounts or refunds.',
    ],
  ),
  ConsumerResponsibility(
    id: 'keep-proof',
    title: 'Keep Proof & Act Responsibly',
    icon: Icons.folder_outlined,
    summary:
        'Store warranties, order confirmations, and raise honest, well-documented complaints when needed.',
    whyItMatters:
        'Accurate records make disputes fair and quick to resolve, and honest reporting helps protect other consumers from defective goods.',
    example:
        'When your washing machine stops working within warranty, you pull up the saved invoice and warranty card, allowing the service center to schedule a free repair immediately.',
    checklist: [
      'Save photos of serial numbers, warranty cards, and delivery confirmations.',
      'Use products as instructed so you do not accidentally void warranty coverage.',
      'Report unsafe goods or misleading practices calmly with factual evidence.',
    ],
  ),
];
