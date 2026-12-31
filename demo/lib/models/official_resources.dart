import 'package:material_ui/material_ui.dart';

/// A single verified contact channel (helpline, SMS, WhatsApp, or email).
class ResourceContact {
  const ResourceContact({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;
}

/// An official, verified Indian consumer grievance or protection resource.
class OfficialResource {
  const OfficialResource({
    required this.id,
    required this.name,
    required this.authority,
    required this.icon,
    required this.purpose,
    required this.websiteUrl,
    required this.whenToUse,
    this.contacts = const [],
    this.timings,
  });

  final String id;
  final String name;
  final String authority;
  final IconData icon;
  final String purpose;
  final String websiteUrl;
  final String whenToUse;
  final List<ResourceContact> contacts;
  final String? timings;
}

const String legalInformationSummary =
    'This app provides general legal information—such as explanations of consumer rights, common procedures, and links to official government portals—for educational and awareness purposes only.';

const String legalAdviceSummary =
    'It does not provide legal advice, evaluate the merits of an individual dispute, or create an advocate-client relationship. For case-specific advice or representation, consult a qualified advocate or official legal aid authority.';

const String officialDomainNote =
    'Always verify that official Indian portals end in .gov.in or .org.in before submitting documents or personal information. Contact details and portal features may be updated by the respective authorities.';

const List<OfficialResource> officialIndianResources = [
  OfficialResource(
    id: 'nch',
    name: 'National Consumer Helpline (NCH)',
    authority: 'Department of Consumer Affairs, Government of India',
    icon: Icons.support_agent_outlined,
    purpose:
        'Single-window pre-litigation helpline to register and track everyday consumer grievances across India.',
    websiteUrl: 'https://consumerhelpline.gov.in',
    whenToUse:
        'First step for unresolved complaints about defective products, billing errors, online orders, or deficient services.',
    contacts: [
      ResourceContact(
        label: 'Toll-Free Helpline',
        value: '1915',
        icon: Icons.call_outlined,
      ),
      ResourceContact(
        label: 'Alternate Toll-Free',
        value: '1800-11-4000',
        icon: Icons.phone_in_talk_outlined,
      ),
      ResourceContact(
        label: 'WhatsApp / SMS',
        value: '+91 8800001915',
        icon: Icons.chat_outlined,
      ),
    ],
    timings: '8:00 AM – 8:00 PM (all days except national holidays)',
  ),
  OfficialResource(
    id: 'e-jagriti',
    name: 'e-Jagriti Portal',
    authority: 'Department of Consumer Affairs, Government of India',
    icon: Icons.gavel_outlined,
    purpose:
        'Unified online portal for filing formal complaints, paying fees, tracking case status, and attending virtual hearings across District, State, and National Consumer Commissions (integrates the erstwhile e-Daakhil system).',
    websiteUrl: 'https://e-jagriti.gov.in',
    whenToUse:
        'When a dispute is unresolved through the seller or NCH and you want to file a formal case before a Consumer Disputes Redressal Commission.',
  ),
  OfficialResource(
    id: 'doca-ccpa',
    name: 'Department of Consumer Affairs (DoCA & CCPA)',
    authority: 'Ministry of Consumer Affairs, Food & Public Distribution',
    icon: Icons.account_balance_outlined,
    purpose:
        'Official portal publishing consumer protection rules, advisories, guidelines, and orders of the Central Consumer Protection Authority (CCPA).',
    websiteUrl: 'https://consumeraffairs.gov.in',
    whenToUse:
        'For official rules, guidelines, and class-wide matters like misleading advertisements or unfair trade practices. Individual grievances should be filed via NCH or e-Jagriti.',
  ),
  OfficialResource(
    id: 'cybercrime',
    name: 'National Cyber Crime Reporting Portal',
    authority: 'Ministry of Home Affairs (I4C), Government of India',
    icon: Icons.security_outlined,
    purpose:
        'Official platform to report online financial frauds (UPI scams, phishing, card fraud) and other cybercrimes with acknowledgment tracking.',
    websiteUrl: 'https://cybercrime.gov.in',
    whenToUse:
        'Immediately after suspected online payment fraud, phishing links, fake seller scams, or unauthorized account access.',
    contacts: [
      ResourceContact(
        label: 'Financial Fraud Helpline',
        value: '1930',
        icon: Icons.call_outlined,
      ),
    ],
  ),
  OfficialResource(
    id: 'rbi-cms',
    name: 'RBI Complaint Management System (CMS)',
    authority: 'Reserve Bank of India (Integrated Ombudsman Scheme)',
    icon: Icons.credit_card_outlined,
    purpose:
        'Single-window portal for grievances against RBI-regulated banks, NBFCs, and digital payment providers.',
    websiteUrl: 'https://cms.rbi.org.in',
    whenToUse:
        'If your bank or payment provider rejected your complaint, did not respond within 30 days, or gave an unsatisfactory reply.',
    contacts: [
      ResourceContact(
        label: 'Ombudsman Contact Centre',
        value: '14448',
        icon: Icons.call_outlined,
      ),
      ResourceContact(
        label: 'Official Email',
        value: 'crpc@rbi.org.in',
        icon: Icons.email_outlined,
      ),
    ],
    timings: 'Monday to Friday, 9:30 AM – 5:15 PM',
  ),
];
