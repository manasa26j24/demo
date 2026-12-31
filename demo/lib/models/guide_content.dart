import 'package:material_ui/material_ui.dart';

/// One numbered step inside a practical consumer guide.
class GuideStep {
  const GuideStep({
    required this.title,
    required this.description,
    required this.tip,
  });

  final String title;
  final String description;
  final String tip;
}

/// Complete step-by-step guide with an interactive readiness checklist.
class GuideItem {
  const GuideItem({
    required this.id,
    required this.icon,
    required this.title,
    required this.readTime,
    required this.summary,
    required this.steps,
    required this.checklist,
  });

  final String id;
  final IconData icon;
  final String title;
  final String readTime;
  final String summary;
  final List<GuideStep> steps;
  final List<String> checklist;
}

const List<GuideItem> guideItems = [
  GuideItem(
    id: 'complaint-guide',
    icon: Icons.description_outlined,
    title: 'How to Raise a Consumer Complaint',
    readTime: '5 min read',
    summary:
        'Follow these clear steps—from collecting bills and evidence to contacting the seller and escalating if needed.',
    steps: [
      GuideStep(
        title: 'Collect Bills & Receipts',
        description:
            'Gather your original bill, digital invoice, order ID, payment confirmation, and warranty card so you can prove when and where you bought the item.',
        tip: 'Save a clear photo or PDF backup in case thermal paper receipts fade.',
      ),
      GuideStep(
        title: 'Gather Clear Evidence',
        description:
            'Take well-lit photos or a short video showing the defect, damage, wrong item, or billing error. Include packaging labels, serial numbers, and expiry dates.',
        tip: 'Record dates and keep screenshots of chats, emails, and delivery updates.',
      ),
      GuideStep(
        title: 'Check Return & Warranty Terms',
        description:
            'Review the seller’s return window, refund rules, and warranty coverage before reaching out so you know what remedy applies.',
        tip: 'Act promptly before the return or exchange window closes.',
      ),
      GuideStep(
        title: 'Contact the Seller in Writing',
        description:
            'Email, message, or submit a support ticket clearly explaining the problem. Attach your bill and evidence, and state whether you want a repair, replacement, or refund.',
        tip: 'Keep the tone polite and factual, and ask for a written ticket or reference number.',
      ),
      GuideStep(
        title: 'Escalate to the Grievance Desk',
        description:
            'If the seller ignores your message or refuses a valid claim, send a formal follow-up to the company’s grievance officer or customer relations manager.',
        tip: 'Set a clear response window (for example, 7 days) and save every reply.',
      ),
      GuideStep(
        title: 'File a Formal Consumer Complaint',
        description:
            'When internal escalation fails, submit your complete evidence file to your national/local consumer helpline, dispute commission, or payment provider for a chargeback.',
        tip: 'Organize bills, photos, and messages chronologically to speed up review.',
      ),
    ],
    checklist: [
      'Original bill, digital invoice, or payment receipt',
      'Warranty card or order confirmation email',
      'Clear photos/videos showing the defect or billing error',
      'Written message sent to the seller with a ticket number',
      'Screenshots of seller replies or missed deadlines',
    ],
  ),
  GuideItem(
    id: 'return-defective',
    icon: Icons.assignment_return_outlined,
    title: 'Returning Defective Products',
    readTime: '3 min read',
    summary:
        'Simple steps to document a faulty product and request a smooth replacement or full refund.',
    steps: [
      GuideStep(
        title: 'Stop Using Unsafe Items',
        description:
            'If a product sparks, leaks, smells burnt, or looks unsafe, disconnect it immediately to prevent injury or further damage.',
        tip: 'Safety comes before troubleshooting.',
      ),
      GuideStep(
        title: 'Keep Packaging & Accessories',
        description:
            'Place the item back with its original box, charger, tags, manuals, and free accessories when requesting a return.',
        tip: 'Missing parts can delay refunds or exchanges.',
      ),
      GuideStep(
        title: 'Document Before Sending Back',
        description:
            'Take photos of the product, defect, and shipping label before handing the parcel to a courier or store desk.',
        tip: 'Always collect a stamped return receipt or pickup confirmation.',
      ),
      GuideStep(
        title: 'Track Refund or Replacement',
        description:
            'Follow up using your return ID until the replacement arrives or the refund posts back to your original payment method.',
        tip: 'Save the refund transaction reference number.',
      ),
    ],
    checklist: [
      'Defect photographed before return pickup',
      'Original packaging, tags, and accessories included',
      'Courier pickup or store return receipt saved',
    ],
  ),
  GuideItem(
    id: 'hidden-fees',
    icon: Icons.receipt_long_outlined,
    title: 'Spotting Hidden Fees & Charges',
    readTime: '4 min read',
    summary:
        'What to check on store bills, service quotes, and online checkouts before paying.',
    steps: [
      GuideStep(
        title: 'Review the Full Breakdown',
        description:
            'Check the subtotal, taxes, delivery charges, convenience fees, and service add-ons before confirming payment.',
        tip: 'Compare the checkout total against the advertised price.',
      ),
      GuideStep(
        title: 'Watch Pre-Checked Add-Ons',
        description:
            'Look carefully for optional warranties, donations, tips, or subscriptions selected automatically during checkout.',
        tip: 'Uncheck anything you did not knowingly choose.',
      ),
      GuideStep(
        title: 'Verify Your Final Bill',
        description:
            'Match every line item on your final receipt against what you actually bought and any advertised discount.',
        tip: 'Report duplicate or incorrect charges immediately.',
      ),
      GuideStep(
        title: 'Request Written Correction',
        description:
            'If an unapproved fee appears, ask the seller for an itemized explanation and written adjustment or refund.',
        tip: 'Keep a screenshot of the original price quote.',
      ),
    ],
    checklist: [
      'Checkout total matches advertised price plus disclosed tax/shipping',
      'No unwanted optional add-ons or auto-renewals selected',
      'Final itemized bill saved for reference',
    ],
  ),
];
