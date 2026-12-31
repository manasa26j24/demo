import 'package:material_ui/material_ui.dart';

/// Represents a consumer rights category shown on Home and Rights screens.
class RightCategory {
  const RightCategory({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.highlights,
  });

  final String id;
  final String title;
  final String description;
  final IconData icon;
  final List<String> highlights;
}

const List<RightCategory> consumerCategories = [
  RightCategory(
    id: 'product-purchase',
    title: 'Product Purchase',
    description:
        'Rights covering product quality, accurate billing, warranties, and defective returns.',
    icon: Icons.shopping_bag_outlined,
    highlights: [
      'Receive a valid bill or invoice showing full pricing.',
      'Check labels, expiry dates, safety marks, and warranty terms.',
      'Request repair, replacement, or refund for defective goods.',
    ],
  ),
  RightCategory(
    id: 'online-shopping',
    title: 'Online Shopping',
    description:
        'Protections for digital payments, delayed deliveries, cancellations, and refunds.',
    icon: Icons.local_shipping_outlined,
    highlights: [
      'Verify clear total price, shipping fees, and return window before paying.',
      'Claim refunds for damaged, wrong, or undelivered orders.',
      'Use secure payment methods and keep order confirmation emails.',
    ],
  ),
  RightCategory(
    id: 'services',
    title: 'Services',
    description:
        'Fair standards for repairs, utilities, subscriptions, bookings, and support.',
    icon: Icons.handyman_outlined,
    highlights: [
      'Expect services to match the agreed quality, scope, and timeline.',
      'Get upfront estimates with no hidden charges after completion.',
      'Seek redressal for deficient service or unfair cancellations.',
    ],
  ),
];
