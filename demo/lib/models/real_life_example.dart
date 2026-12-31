import 'package:material_ui/material_ui.dart';

/// Groups real-life consumer situations into clear topics.
enum ExampleCategory {
  defectiveProducts('Defective Products', Icons.report_problem_outlined),
  billingErrors('Billing Errors', Icons.receipt_long_outlined),
  consumerProblems('Consumer Problems', Icons.support_agent_outlined);

  const ExampleCategory(this.label, this.icon);

  final String label;
  final IconData icon;
}

/// A real-life consumer scenario paired with the rights that apply.
class RealLifeExample {
  const RealLifeExample({
    required this.id,
    required this.category,
    required this.title,
    required this.situation,
    required this.relevantRightIds,
    required this.explanation,
    required this.whatToDo,
  });

  final String id;
  final ExampleCategory category;
  final String title;
  final String situation;
  final List<String> relevantRightIds;
  final String explanation;
  final List<String> whatToDo;
}

const List<RealLifeExample> realLifeExamples = [
  RealLifeExample(
    id: 'overheating-charger',
    category: ExampleCategory.defectiveProducts,
    title: 'Overheating Phone Charger',
    situation:
        'A newly purchased charger becomes dangerously hot and emits a burning smell during normal use.',
    relevantRightIds: ['safety', 'redressal'],
    explanation:
        'The Right to Safety protects you from hazardous electronics that can cause shock or fire. The Right to Redressal lets you demand a full refund or safe replacement.',
    whatToDo: [
      'Unplug and stop using the charger immediately.',
      'Take clear photos or a short video showing the defect and keep the bill.',
      'Contact the seller or manufacturer for a replacement, refund, or safety recall report.',
    ],
  ),
  RealLifeExample(
    id: 'cracked-blender',
    category: ExampleCategory.defectiveProducts,
    title: 'Damaged Appliance Out of the Box',
    situation:
        'You open a sealed kitchen blender at home and discover a cracked jar and a missing warranty card.',
    relevantRightIds: ['information', 'redressal'],
    explanation:
        'The Right to Information covers receiving complete warranty details and product terms. The Right to Redressal entitles you to a defect-free replacement or refund.',
    whatToDo: [
      'Photograph the box, cracked item, and missing paperwork before discarding packaging.',
      'Request an immediate exchange or refund within the return window.',
      'Keep written confirmation of your replacement or warranty claim.',
    ],
  ),
  RealLifeExample(
    id: 'double-charge',
    category: ExampleCategory.billingErrors,
    title: 'Charged Twice at Checkout',
    situation:
        'After a payment terminal times out, your card statement shows two identical deductions for one grocery purchase.',
    relevantRightIds: ['information', 'heard', 'redressal'],
    explanation:
        'The Right to Information entitles you to an accurate itemized bill. The Right to Be Heard and Right to Redressal ensure your dispute is reviewed and the extra charge is refunded.',
    whatToDo: [
      'Keep the receipt and screenshot both transactions on your bank statement.',
      'Report the duplicate charge to the store manager and request a written reversal note.',
      'If not reversed promptly, raise a formal dispute with your bank or card issuer.',
    ],
  ),
  RealLifeExample(
    id: 'hidden-fees',
    category: ExampleCategory.billingErrors,
    title: 'Unexpected Fees on a Bill',
    situation:
        'Your monthly service invoice or online checkout includes an unapproved add-on fee that was never clearly disclosed.',
    relevantRightIds: ['information', 'choose'],
    explanation:
        'The Right to Information requires clear upfront pricing before you agree to pay. The Right to Choose protects you from being forced into optional add-ons without consent.',
    whatToDo: [
      'Compare the invoice against your original quote or order summary.',
      'Ask the provider to itemize and remove any unapproved or optional fee.',
      'Turn off unwanted auto-renewals or add-on plans in writing.',
    ],
  ),
  RealLifeExample(
    id: 'undelivered-order',
    category: ExampleCategory.consumerProblems,
    title: 'Delayed or Undelivered Online Order',
    situation:
        'An online order is marked delivered even though you never received the package, and the seller stops replying.',
    relevantRightIds: ['heard', 'redressal'],
    explanation:
        'The Right to Be Heard lets you escalate the complaint to a grievance desk or platform support. The Right to Redressal protects your right to a re-shipment or full refund.',
    whatToDo: [
      'Document the tracking status, order ID, and all unanswered messages.',
      'Submit a formal complaint through the platform grievance or customer care desk.',
      'Escalate to a consumer helpline or request a payment chargeback if unresolved.',
    ],
  ),
  RealLifeExample(
    id: 'fake-prize-scam',
    category: ExampleCategory.consumerProblems,
    title: 'Fake Prize Message Asking for OTP',
    situation:
        'A message claims you won a lucky draw and asks for a small processing fee or bank OTP to release the prize.',
    relevantRightIds: ['education', 'safety'],
    explanation:
        'The Right to Consumer Education helps you recognize common scams and protect your finances. The Right to Safety extends to avoiding harmful and fraudulent practices.',
    whatToDo: [
      'Never share OTPs, PINs, card details, or advance fees to claim a prize.',
      'Verify any promotion directly through the company’s official website or helpline.',
      'Block the sender and report the scam to your bank or cyber-crime reporting portal.',
    ],
  ),
];
