import 'package:material_ui/material_ui.dart';

/// Detailed explanation model for a single consumer right.
class ConsumerRight {
  const ConsumerRight({
    required this.id,
    required this.title,
    required this.icon,
    required this.shortDescription,
    required this.meaning,
    required this.importance,
    required this.realLifeExample,
    required this.practicalApplications,
  });

  final String id;
  final String title;
  final IconData icon;
  final String shortDescription;
  final String meaning;
  final String importance;
  final String realLifeExample;
  final List<String> practicalApplications;
}

const List<ConsumerRight> consumerRights = [
  ConsumerRight(
    id: 'safety',
    title: 'Right to Safety',
    icon: Icons.health_and_safety_outlined,
    shortDescription: 'Protection from hazardous goods and unsafe services.',
    meaning:
        'You have the right to be protected against products, production processes, and services that could harm your health, life, or property.',
    importance:
        'Everyday items like electrical appliances, food, medicines, and toys can cause serious injury if poorly made. This right ensures sellers meet safety standards before selling to the public.',
    realLifeExample:
        'You buy a new electric kettle that overheats and sparks during normal use because of faulty wiring. Because of the Right to Safety, you can stop using it, report the hazard, and demand a refund or safe replacement.',
    practicalApplications: [
      'Check for recognized quality and safety certification marks on appliances and helmets.',
      'Read warning labels, age restrictions, and usage instructions before using a product.',
      'Report unsafe food, expired medicine, or defective electronics to the seller and safety authorities.',
    ],
  ),
  ConsumerRight(
    id: 'information',
    title: 'Right to Information',
    icon: Icons.info_outline_rounded,
    shortDescription: 'Clear details on price, quality, quantity, and expiry.',
    meaning:
        'You have the right to know accurate, complete, and clear facts about a product or service—such as its price, ingredients, weight, batch number, manufacturing date, and terms—before you buy.',
    importance:
        'Honest information protects you from misleading advertisements, hidden fees, counterfeit goods, and unsafe ingredients, letting you make confident buying decisions.',
    realLifeExample:
        'At a supermarket, a packaged snack has no expiry date or ingredient list, or an online checkout adds an unexpected fee at the last step. You have the right to ask for full details and refuse to buy items lacking clear labeling.',
    practicalApplications: [
      'Inspect packaging for MRP/total price, net weight, ingredients, and manufacturing or expiry dates.',
      'Compare total costs including taxes, delivery charges, and cancellation policies before paying online.',
      'Ask sellers for written warranty terms and itemized bills rather than relying on verbal promises.',
    ],
  ),
  ConsumerRight(
    id: 'choose',
    title: 'Right to Choose',
    icon: Icons.check_circle_outline_rounded,
    shortDescription: 'Freedom to pick from fair options at competitive prices.',
    meaning:
        'You have the right to access a variety of goods and services at fair, competitive prices without being forced, pressured, or tricked into buying one specific brand or bundle.',
    importance:
        'Fair choice encourages businesses to improve quality and keep prices reasonable while stopping monopolies or high-pressure sales tactics from taking advantage of buyers.',
    realLifeExample:
        'A dealer insists you must buy an expensive extended warranty or a specific accessory to purchase a phone. You have the right to decline optional add-ons and choose only what you actually want.',
    practicalApplications: [
      'Compare prices, features, and reviews across multiple stores or platforms before purchasing.',
      'Decline unwanted add-ons, bundled insurance, or auto-renewals that are marked optional.',
      'Walk away from high-pressure sales claims and choose sellers offering transparent terms.',
    ],
  ),
  ConsumerRight(
    id: 'heard',
    title: 'Right to Be Heard',
    icon: Icons.record_voice_over_outlined,
    shortDescription: 'Confidence that your complaints and feedback receive attention.',
    meaning:
        'You have the right to voice concerns, submit complaints, and be fairly listened to by businesses, grievance officers, and consumer forums when something goes wrong.',
    importance:
        'Without a voice, individual buyers would be ignored by large companies. This right guarantees there is a proper channel to record your issue and expect a timely response.',
    realLifeExample:
        'Your internet provider repeatedly drops service even though you pay the full monthly bill. You raise a ticket with customer support and escalate it to the grievance officer, keeping a written record until the issue is reviewed.',
    practicalApplications: [
      'Submit complaints in writing (email, app ticket, or letter) so you have a clear timestamped record.',
      'Save order numbers, chat transcripts, invoices, and photos of damaged goods as supporting proof.',
      'Escalate unresolved issues to a company grievance desk or an official consumer helpline.',
    ],
  ),
  ConsumerRight(
    id: 'redressal',
    title: 'Right to Redressal',
    icon: Icons.gavel_outlined,
    shortDescription: 'Refunds, replacements, or remedies for unfair practices.',
    meaning:
        'You have the right to seek a fair settlement—such as a repair, replacement, full refund, or compensation—when you receive defective goods, poor services, or suffer from unfair trade practices.',
    importance:
        'Knowing your rights is only effective when you can get a real solution. Redressal ensures consumers do not have to absorb financial losses caused by faulty products or broken promises.',
    realLifeExample:
        'You order shoes online and receive a torn pair in the wrong size, and the seller initially ignores your return message. Under the Right to Redressal, you can formally claim a replacement or full refund through the platform or a consumer dispute forum.',
    practicalApplications: [
      'Politely state the exact remedy you want (repair, replacement, or refund) and set a reasonable deadline.',
      'Attach copies of your receipt, warranty card, and clear photos or videos showing the defect.',
      'If the seller refuses a valid claim, file a formal dispute with your local consumer commission or payment provider.',
    ],
  ),
  ConsumerRight(
    id: 'education',
    title: 'Right to Consumer Education',
    icon: Icons.school_outlined,
    shortDescription: 'Knowledge to recognize scams, rights, and smart choices.',
    meaning:
        'You have the right to gain the knowledge and practical skills needed to stay informed, recognize unfair practices, and protect your interests as a lifelong consumer.',
    importance:
        'An informed buyer is much less likely to fall for fake offers, billing errors, or online scams. Consumer education empowers you and your family to shop smarter every day.',
    realLifeExample:
        'You receive a text message claiming you won a prize and asking for your bank OTP to claim it. Because you learned about consumer safety and digital fraud, you ignore the message and report it instead of losing money.',
    practicalApplications: [
      'Read short guides on product warranties, return windows, and digital payment safety.',
      'Verify official seller websites and avoid sharing OTPs, PINs, or passwords with anyone.',
      'Share helpful tips about consumer rights and common scams with friends and family members.',
    ],
  ),
];
