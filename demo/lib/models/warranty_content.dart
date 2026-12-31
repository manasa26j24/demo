import 'package:material_ui/material_ui.dart';

/// Explains one core aspect of product warranties.
class WarrantyTopic {
  const WarrantyTopic({
    required this.id,
    required this.title,
    required this.icon,
    required this.summary,
    required this.example,
    required this.keyPoints,
  });

  final String id;
  final String title;
  final IconData icon;
  final String summary;
  final String example;
  final List<String> keyPoints;
}

/// One step in a typical warranty claim process.
class WarrantyClaimStep {
  const WarrantyClaimStep({
    required this.title,
    required this.description,
    required this.tip,
  });

  final String title;
  final String description;
  final String tip;
}

const String warrantyExampleScenario =
    'You buy a mixer grinder with a 2-year warranty. Ten months later, the motor stops working during normal kitchen use. Because you kept the digital invoice, serial number, and warranty card, the authorized service center inspects it and repairs the motor free of charge under warranty.';

const String warrantyNote =
    'Warranty coverage, exclusions, and repair-vs-replacement decisions depend on the manufacturer or seller’s stated warranty terms and applicable consumer protection laws.';

const List<WarrantyTopic> warrantyTopics = [
  WarrantyTopic(
    id: 'product-warranties',
    title: 'What Is a Product Warranty?',
    icon: Icons.verified_user_outlined,
    summary:
        'A warranty is a written promise from a manufacturer or seller to repair, replace, or address manufacturing defects during a specified period.',
    example:
        'If a laptop keyboard fails on its own within the warranty term, it is usually covered. Accidental drops or liquid spills are generally excluded unless you bought extra damage protection.',
    keyPoints: [
      'Manufacturer warranty covers defects directly through authorized service centers.',
      'Seller or store warranty may apply for shorter periods or specific refurbished items.',
      'Extended warranty adds extra coverage time after the standard warranty ends.',
    ],
  ),
  WarrantyTopic(
    id: 'warranty-periods',
    title: 'Warranty Periods',
    icon: Icons.calendar_today_outlined,
    summary:
        'The warranty period is how long your coverage lasts—usually starting from the invoice purchase date or delivery date.',
    example:
        'A washing machine may include a 2-year full appliance warranty along with a separate 10-year warranty on the motor only.',
    keyPoints: [
      'Check the exact start and end dates stated on your invoice or warranty card.',
      'Main products and accessories (like batteries, chargers, or cables) often have different warranty lengths.',
      'Always register products online only on the brand’s official website if required for extended coverage.',
    ],
  ),
  WarrantyTopic(
    id: 'proof-of-purchase',
    title: 'Proof of Purchase',
    icon: Icons.receipt_long_outlined,
    summary:
        'Proof of purchase confirms when, where, and what you bought—it is almost always required to approve a warranty claim.',
    example:
        'A faded thermal paper receipt may be hard to read a year later. Saving a quick photo of the bill and the box’s serial number guarantees smooth claim approval.',
    keyPoints: [
      'Valid proof typically includes a printed bill, PDF/email invoice, or store order receipt showing date and seller details.',
      'Keep the warranty card and record the product’s serial or IMEI number.',
      'Store digital backups in a dedicated folder so you can find them quickly during a claim.',
    ],
  ),
];

const List<WarrantyClaimStep> warrantyClaimSteps = [
  WarrantyClaimStep(
    title: 'Check Coverage & Period',
    description:
        'Confirm your purchase date is still inside the warranty window and check whether the issue looks like a manufacturing defect rather than accidental damage.',
    tip: 'Review the warranty exclusions section before visiting a service center.',
  ),
  WarrantyClaimStep(
    title: 'Gather Proof & Serial Number',
    description:
        'Collect your invoice, warranty card, and clear photos/videos showing the fault along with the product serial number.',
    tip: 'Bring or upload copies—keep the original safe when possible.',
  ),
  WarrantyClaimStep(
    title: 'Contact Authorized Support',
    description:
        'Raise a claim with the brand’s authorized service center or the seller through official phone, email, or app channels.',
    tip: 'Ask for a complaint or service request number for tracking.',
  ),
  WarrantyClaimStep(
    title: 'Inspection, Repair, or Replacement',
    description:
        'A technician inspects the product to verify the defect and then repairs it, replaces the faulty part, or provides a replacement unit under warranty terms.',
    tip: 'Always collect a signed job sheet showing the item condition when handing it in.',
  ),
  WarrantyClaimStep(
    title: 'Save Final Service Records',
    description:
        'Test the repaired or replaced item promptly and keep the service closure receipt showing what work was completed.',
    tip: 'Documented repeat repairs help if you later need an escalation or replacement.',
  ),
];

const List<String> warrantyClaimChecklist = [
  'Purchase date is within the valid warranty period',
  'Original or digital bill/invoice is readable and saved',
  'Product serial number and warranty card are recorded',
  'Clear photos/video of the issue ready for inspection',
];
