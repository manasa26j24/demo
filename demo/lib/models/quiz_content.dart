import 'package:material_ui/material_ui.dart';

/// A single multiple-choice question with answer explanation.
class QuizQuestion {
  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

/// A themed multiple-choice quiz set.
class QuizTopic {
  const QuizTopic({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.questions,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final List<QuizQuestion> questions;
}

const List<QuizTopic> quizTopics = [
  QuizTopic(
    id: 'rights-basics',
    title: 'Consumer Rights Basics',
    subtitle: 'Test your knowledge of core everyday rights.',
    icon: Icons.gavel_outlined,
    questions: [
      QuizQuestion(
        question:
            'Which right protects you from hazardous goods like a sparking electric kettle?',
        options: [
          'Right to Choose',
          'Right to Safety',
          'Right to Consumer Education',
          'Right to Be Heard',
        ],
        correctIndex: 1,
        explanation:
            'The Right to Safety protects consumers against products and services that can harm health, life, or property.',
      ),
      QuizQuestion(
        question:
            'A snack packet has no expiry date or ingredient list. Which right lets you demand clear product details?',
        options: [
          'Right to Information',
          'Right to Redressal',
          'Right to Choose',
          'Right to Safety',
        ],
        correctIndex: 0,
        explanation:
            'The Right to Information entitles you to accurate details about price, ingredients, weight, and expiry dates before buying.',
      ),
      QuizQuestion(
        question:
            'A dealer forces you to buy an expensive optional warranty to purchase a phone. Which right does this violate?',
        options: [
          'Right to Safety',
          'Right to Information',
          'Right to Choose',
          'Right to Consumer Education',
        ],
        correctIndex: 2,
        explanation:
            'The Right to Choose protects your freedom to select products freely and decline unwanted optional add-ons.',
      ),
      QuizQuestion(
        question:
            'What does the Right to Be Heard guarantee when you raise a complaint?',
        options: [
          'Free lifetime replacements on all goods',
          'Your concerns are received and fairly considered',
          'Automatic cash compensation without proof',
          'Discounts on your next purchase',
        ],
        correctIndex: 1,
        explanation:
            'The Right to Be Heard ensures there are fair channels to record your complaint and receive a timely response.',
      ),
      QuizQuestion(
        question:
            'You receive torn shoes online and seek a refund or replacement. Which right applies most directly?',
        options: [
          'Right to Redressal',
          'Right to Choose',
          'Right to Consumer Education',
          'Right to Information',
        ],
        correctIndex: 0,
        explanation:
            'The Right to Redressal lets you claim a fair settlement such as repair, replacement, or refund for defective goods.',
      ),
    ],
  ),
  QuizTopic(
    id: 'responsibilities',
    title: 'Consumer Responsibilities',
    subtitle: 'Check smart habits for bills, labels, and returns.',
    icon: Icons.checklist_rounded,
    questions: [
      QuizQuestion(
        question:
            'Why should you check your bill immediately at the store counter?',
        options: [
          'It is only needed for luxury items',
          'To catch pricing or quantity errors early and keep proof of purchase',
          'Stores automatically refund all errors after a year',
          'Bills are not useful for warranty claims',
        ],
        correctIndex: 1,
        explanation:
            'A receipt is your proof of purchase, and checking it early makes fixing mistakes, returns, and warranty claims much faster.',
      ),
      QuizQuestion(
        question:
            'What should you inspect on a product label before adding food or medicine to your cart?',
        options: [
          'Only the box color',
          'Expiry date, ingredients, and allergen or warning details',
          'Only the brand logo',
          'Nothing if the item is on discount',
        ],
        correctIndex: 1,
        explanation:
            'Labels provide essential health and safety facts, helping you avoid expired items, allergens, and improper use.',
      ),
      QuizQuestion(
        question:
            'Before buying clothes online, why should you review the return policy?',
        options: [
          'Return rules are identical across every seller worldwide',
          'To know the return window, conditions, and whether the item is final sale',
          'To avoid reading the product size chart',
          'So you can remove all tags immediately',
        ],
        correctIndex: 1,
        explanation:
            'Return deadlines, tags/packaging requirements, and final-sale rules vary by seller terms.',
      ),
      QuizQuestion(
        question:
            'Which document is almost always required when claiming a product warranty?',
        options: [
          'A social media photo of the box',
          'A readable bill/invoice or valid proof of purchase',
          'A handwritten note without dates',
          'Your bank ATM PIN',
        ],
        correctIndex: 1,
        explanation:
            'Proof of purchase confirms when and where you bought the product so coverage within the warranty period can be verified.',
      ),
      QuizQuestion(
        question:
            'Thermal paper receipts can fade over time. What is a smart consumer habit?',
        options: [
          'Throw them away immediately after leaving the shop',
          'Save a photo or PDF copy along with the serial number',
          'Write only the store name on your phone',
          'Wait until the product breaks to look for the receipt',
        ],
        correctIndex: 1,
        explanation:
            'Digital backups of receipts and serial numbers ensure your proof stays readable throughout the warranty period.',
      ),
    ],
  ),
  QuizTopic(
    id: 'digital-safety',
    title: 'Digital Safety & Redressal',
    subtitle: 'Spot scams, hidden charges, and official Indian helplines.',
    icon: Icons.shield_outlined,
    questions: [
      QuizQuestion(
        question:
            'A stranger asks you to scan a QR code and enter your UPI PIN to receive a refund. What should you do?',
        options: [
          'Scan it quickly before it expires',
          'Refuse immediately—entering a PIN sends money out, not in',
          'Share your OTP instead of your PIN',
          'Enter half of your PIN to test it',
        ],
        correctIndex: 1,
        explanation:
            'Scanning a QR code and entering your UPI PIN authorizes money leaving your account, never receiving a refund.',
      ),
      QuizQuestion(
        question:
            'Which is a warning sign of a suspicious online seller?',
        options: [
          'Clear return policy and physical address',
          'Verified buyer photo reviews',
          '70% off a new phone with direct bank transfer only and no contact info',
          'HTTPS padlock on the official brand domain',
        ],
        correctIndex: 2,
        explanation:
            'Unrealistic discounts, missing contact details, and requests for off-platform direct transfers are classic scam red flags.',
      ),
      QuizQuestion(
        question:
            'What is the official toll-free number for India’s National Consumer Helpline (NCH)?',
        options: [
          '1915',
          '1930',
          '14448',
          '1098',
        ],
        correctIndex: 0,
        explanation:
            '1915 (or 1800-11-4000) is the National Consumer Helpline toll-free number on consumerhelpline.gov.in.',
      ),
      QuizQuestion(
        question:
            'Which helpline should you call immediately after suspected online financial fraud in India?',
        options: [
          '1915',
          '1930',
          '1001',
          '1811',
        ],
        correctIndex: 1,
        explanation:
            '1930 is the official National Cyber Crime financial fraud helpline connected with cybercrime.gov.in.',
      ),
      QuizQuestion(
        question:
            'An online app quietly adds a pre-checked fee only on the final payment screen. What is this called?',
        options: [
          'Warranty coverage',
          'Hidden charge / drip pricing',
          'Right to Education',
          'Valid proof of purchase',
        ],
        correctIndex: 1,
        explanation:
            'Unexpected fees added late in checkout without clear upfront disclosure are hidden charges. Always review the final total before paying.',
      ),
    ],
  ),
];
