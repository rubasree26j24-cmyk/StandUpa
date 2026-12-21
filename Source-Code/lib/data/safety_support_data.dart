import 'package:material_ui/material_ui.dart';
import '../models/awareness_content.dart';

const List<HelplineContact> emergencyHelplines = [
  HelplineContact(
    name: 'Childline India',
    number: '1098',
    description:
        '24/7 free emergency helpline for children in need of care, safety, or protection.',
    availability: '24 x 7 • Toll-Free',
    icon: Icons.child_care_rounded,
  ),
  HelplineContact(
    name: 'National Emergency Number',
    number: '112',
    description:
        'Single emergency response number for police, medical, or immediate danger.',
    availability: '24 x 7 • All-in-One Emergency',
    icon: Icons.emergency_rounded,
  ),
  HelplineContact(
    name: 'National Cyber Crime Helpline',
    number: '1930',
    description:
        'Report serious cyberbullying, blackmail, fake profiles, or online harassment.',
    availability: '24 x 7 • Cyber Safety',
    icon: Icons.security_rounded,
  ),
  HelplineContact(
    name: 'Police Emergency',
    number: '100',
    description:
        'Direct police assistance during physical threats, assault, or urgent safety risks.',
    availability: '24 x 7 • Police',
    icon: Icons.local_police_rounded,
  ),
];

const List<String> personalSafetyTips = [
  'Stay near friends, teachers, or busy common areas during breaks and dispersal.',
  'Keep your phone, social media, and messaging privacy settings restricted to trusted contacts.',
  'Never agree to meet someone in an isolated spot to "settle" a conflict.',
  'Save important parent/guardian phone numbers on speed dial or write them in your diary.',
  'If an online account threatens or blackmails you, stop replying, screenshot everything, and tell an adult immediately.',
];

const List<String> trustedAdultSteps = [
  'Pick someone calm and dependable: a parent, guardian, older sibling, class teacher, or school counselor.',
  'Bring your written incident log or StandUpa summary so you do not feel pressured to remember everything on the spot.',
  'Be honest about how long it has been happening and how it affects your sleep, studies, or safety.',
  'If the first adult you tell does not take it seriously, do NOT give up — approach another trusted adult, the counselor, or the principal.',
];

const List<String> schoolReportingChannels = [
  '1. Class Teacher or Subject Teacher — best for immediate classroom seating, group issues, or peer supervision.',
  '2. School Counselor / Wellness Coordinator — safe confidential space for emotional support and reporting help.',
  '3. School Anti-Bullying Committee / Principal — formal written complaints, repeated incidents, or bus/campus safety action.',
  '4. Parent-Teacher Escalation & District Child Protection / NCPCR — if a school fails to act on serious or ongoing harm.',
];
