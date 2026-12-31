import 'package:material_ui/material_ui.dart';

/// A structured online shopping safety topic with practical bullet points.
class OnlineSafetySection {
  const OnlineSafetySection({
    required this.id,
    required this.title,
    required this.icon,
    required this.summary,
    required this.example,
    required this.tips,
  });

  final String id;
  final String title;
  final IconData icon;
  final String summary;
  final String example;
  final List<String> tips;
}

const List<OnlineSafetySection> onlineSafetySections = [
  OnlineSafetySection(
    id: 'safe-shopping',
    title: 'Safe Online Shopping',
    icon: Icons.shopping_cart_outlined,
    summary:
        'Check store authenticity, product details, and return policies before placing any online order.',
    example:
        'Instead of tapping a social media ad directly, you search for the brand’s official website, verify the domain spelling, and confirm its 7-day return policy before checking out.',
    tips: [
      'Type the store URL yourself and verify the exact spelling and secure HTTPS padlock.',
      'Read recent verified buyer reviews—especially photo reviews and lower-rated feedback.',
      'Check total price including shipping, taxes, and the return/exchange window before paying.',
      'Save order confirmations, screenshots of the product page, and invoices.',
    ],
  ),
  OnlineSafetySection(
    id: 'suspicious-sellers',
    title: 'Spotting Suspicious Sellers',
    icon: Icons.warning_amber_rounded,
    summary:
        'Watch for warning signs that a seller or website may be unreliable or fraudulent.',
    example:
        'A seller offers a brand-new flagship phone at 70% off, has no physical address or support number, and insists on instant direct bank transfer only—clear signs to walk away.',
    tips: [
      'Be cautious of prices that look far lower than every trusted store.',
      'Avoid sellers with no verifiable address, phone number, or official return policy.',
      'Watch out for copied stock photos, poor spelling, or countdown timers pushing instant payment.',
      'Never move a purchase off a protected marketplace to direct chat or personal transfers.',
    ],
  ),
  OnlineSafetySection(
    id: 'misleading-offers',
    title: 'Recognizing Misleading Offers',
    icon: Icons.local_offer_outlined,
    summary:
        'Look past flashy banners, fake urgency, and hidden fine print before trusting a discount.',
    example:
        'A "90% OFF flash deal" inflates the crossed-out price, adds a large handling fee at the final checkout screen, and pre-selects a paid monthly subscription.',
    tips: [
      'Compare the final checkout total—not just the advertised banner price or percentage off.',
      'Look out for "free trial" offers that automatically convert into paid renewals.',
      'Uncheck pre-selected add-ons like extended warranties, insurance, or donations you did not ask for.',
      'Check promo conditions such as minimum spend, expiry dates, and non-returnable rules.',
    ],
  ),
  OnlineSafetySection(
    id: 'digital-payments',
    title: 'Digital Payment Protection',
    icon: Icons.lock_outline_rounded,
    summary:
        'Protect your bank account, cards, and UPI/wallet apps every time you pay digitally.',
    example:
        'A "buyer" sends a QR code saying you must scan it and enter your PIN to receive a refund. You stop immediately because entering a PIN or OTP always sends money out—never receives it.',
    tips: [
      'Never share OTPs, UPI PINs, CVV numbers, or passwords with anyone—including callers claiming to be bank staff.',
      'Remember: scanning a QR code or entering a PIN approves a payment out of your account, never a refund in.',
      'Prefer official apps and payment methods with buyer protection or chargeback support over direct transfers.',
      'Turn on instant SMS/email alerts and avoid saving card details on unfamiliar websites or public Wi-Fi.',
    ],
  ),
];

const List<String> beforeYouPayChecklist = [
  'Seller website spelling, contact info, and HTTPS padlock look genuine',
  'Return, refund, and warranty terms checked before checkout',
  'Final total verified with no unexpected fees or pre-checked add-ons',
  'Paying through an official app or protected payment method',
  'No OTP, PIN, CVV, or unknown QR code shared with anyone',
];
