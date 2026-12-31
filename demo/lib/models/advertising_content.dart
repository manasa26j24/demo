import 'package:material_ui/material_ui.dart';

/// Explains one deceptive marketing or pricing practice with an example.
class AdvertisingTopic {
  const AdvertisingTopic({
    required this.id,
    required this.title,
    required this.icon,
    required this.summary,
    required this.example,
    required this.redFlags,
  });

  final String id;
  final String title;
  final IconData icon;
  final String summary;
  final String example;
  final List<String> redFlags;
}

/// One general step for reporting a suspected advertising or pricing violation.
class ReportingStep {
  const ReportingStep({
    required this.title,
    required this.description,
    required this.tip,
  });

  final String title;
  final String description;
  final String tip;
}

const String advertisingNote =
    'Advertising standards and official reporting channels vary by country and local law. Always stick to factual records and screenshots when raising a concern.';

const List<AdvertisingTopic> advertisingTopics = [
  AdvertisingTopic(
    id: 'false-advertising',
    title: 'False Advertising',
    icon: Icons.campaign_outlined,
    summary:
        'False advertising happens when a seller makes a factually untrue claim about a product’s price, material, quality, origin, or availability to get people to buy.',
    example:
        'A shirt is advertised as "100% pure organic cotton," yet the sewn-in care label inside the package reveals it is mostly synthetic polyester.',
    redFlags: [
      'Specs, weight, or ingredients on the label do not match the advertisement.',
      'Fake "original" prices crossed out to make ordinary prices look like huge discounts.',
      'Advertising an out-of-stock "bait" item just to pull buyers toward pricier alternatives.',
    ],
  ),
  AdvertisingTopic(
    id: 'misleading-claims',
    title: 'Misleading Claims',
    icon: Icons.gpp_maybe_outlined,
    summary:
        'Misleading claims use exaggerated promises, vague wording, fake urgency, or buried fine print to create an impression that does not match reality.',
    example:
        'A skincare ad promises "guaranteed permanent results in 24 hours," while tiny fine print admits results are temporary and untested on most skin types.',
    redFlags: [
      'Miracle or "100% guaranteed" claims without clear, verifiable proof.',
      'Fake review quotes, copied badges, or unverified "doctor/expert recommended" tags.',
      'Important conditions hidden in hard-to-read footnotes or pop-up links.',
    ],
  ),
  AdvertisingTopic(
    id: 'hidden-charges',
    title: 'Hidden Charges',
    icon: Icons.money_off_csred_outlined,
    summary:
        'Hidden charges are extra fees—such as handling, packaging, service, or subscription charges—that are not clearly disclosed upfront before you decide to buy.',
    example:
        'A food or ticket app advertises a low flat price, then quietly adds a large "platform & convenience fee" plus an auto-selected tip only on the final payment screen.',
    redFlags: [
      'Final checkout totals noticeably higher than the advertised price (beyond standard taxes).',
      'Pre-checked boxes adding insurance, warranties, donations, or memberships.',
      '"Free trial" offers that automatically charge your card unless cancelled early.',
    ],
  ),
];

const List<ReportingStep> reportingSteps = [
  ReportingStep(
    title: 'Capture the Ad or Price Quote',
    description:
        'Take clear screenshots or photos showing the full advertisement, claimed discount, fine print, website URL, and the date you saw it.',
    tip: 'Save before-and-after checkout screenshots if extra fees appear late.',
  ),
  ReportingStep(
    title: 'Keep Your Bill & Label Proof',
    description:
        'Save your itemized receipt, payment confirmation, product label, and packaging showing any mismatch between what was promised and what was delivered.',
    tip: 'Store digital copies together so everything is easy to attach.',
  ),
  ReportingStep(
    title: 'Contact the Business in Writing',
    description:
        'Send a calm, factual email or support ticket pointing out the mismatch or unexpected charge and asking for clarification, correction, or a refund.',
    tip: 'Request a written reference number and keep every reply.',
  ),
  ReportingStep(
    title: 'Report to the Platform or Payment Desk',
    description:
        'If the ad appeared on a social network or marketplace, use its in-app "Report Ad / Misleading Listing" tool. For unauthorized charges, notify your payment provider.',
    tip: 'Brief, factual descriptions with attached proof are reviewed faster.',
  ),
  ReportingStep(
    title: 'Escalate to Official Consumer Authorities',
    description:
        'For unresolved or serious violations, submit your evidence file to your local consumer protection agency, consumer helpline, or advertising standards body.',
    tip: 'Include dates, exact amounts, seller name, and copies of prior messages.',
  ),
];

const List<String> reportingEvidenceChecklist = [
  'Screenshot or photo of the original ad, claim, or price banner',
  'Checkout or itemized bill showing any hidden or mismatched charge',
  'Photo of actual product/label if different from advertised details',
  'Written message to the seller or platform report confirmation',
];
