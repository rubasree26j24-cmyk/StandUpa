import '../models/awareness_content.dart';

const List<GovResourceLink> officialGovResources = [
  GovResourceLink(
    id: 'gov_ncpcr',
    title: 'NCPCR — National Commission for Protection of Child Rights',
    organization: 'Government of India',
    description:
        'Official child rights portal, school safety guidelines, and online complaint e-Box.',
    url: 'https://ncpcr.gov.in/',
  ),
  GovResourceLink(
    id: 'gov_cybercrime',
    title: 'National Cyber Crime Reporting Portal',
    organization: 'Ministry of Home Affairs',
    description:
        'Official portal for reporting cyberbullying, fake profiles, and online abuse.',
    url: 'https://cybercrime.gov.in/',
  ),
  GovResourceLink(
    id: 'gov_cbse',
    title: 'CBSE Official Portal & School Safety Guidelines',
    organization: 'Central Board of Secondary Education',
    description:
        'Anti-bullying committee directives and student well-being circulars for affiliated schools.',
    url: 'https://www.cbse.gov.in/',
  ),
  GovResourceLink(
    id: 'gov_ncert',
    title: 'NCERT — School Safety & Manodarpan Resources',
    organization: 'Ministry of Education',
    description:
        'Psychosocial support, counseling awareness, and safe school handbooks.',
    url: 'https://ncert.nic.in/',
  ),
  GovResourceLink(
    id: 'gov_childline',
    title: 'Childline 1098 Information Portal',
    organization: 'Child Helpline India',
    description:
        'Information on emergency child protection services across India.',
    url: 'https://www.childlineindia.org/',
  ),
];

const List<HelpArticle> helpArticles = [
  HelpArticle(
    id: 'art_bystander',
    title: 'How to Be a Safe Upstander (Without Putting Yourself in Danger)',
    readTime: '3 min read',
    summary:
        'You do not have to confront a bully aggressively to help a classmate. Safe support makes a huge difference.',
    keyTakeaways: [
      'Invite the targeted student to walk or sit with you away from the situation.',
      'Do not forward embarrassing memes, screenshots, or rumors.',
      'Offer to back up what you saw as a witness when a teacher asks.',
    ],
  ),
  HelpArticle(
    id: 'art_evidence',
    title: 'Why Factual Notes Beat Angry Arguments',
    readTime: '3 min read',
    summary:
        'When schools review a complaint, calm timelines with dates, places, and witnesses are much easier to act on.',
    keyTakeaways: [
      'Record facts soon after the event: Who, What, When, Where, and Witnesses.',
      'Use neutral, clear sentences instead of exaggerations.',
      'Keep copies of written reports so follow-up meetings stay organized.',
    ],
  ),
  HelpArticle(
    id: 'art_parents',
    title: 'For Parents & Teachers: Listening Without Blaming',
    readTime: '4 min read',
    summary:
        'Students often stay silent because they fear being blamed, losing their phone, or making things worse.',
    keyTakeaways: [
      'Thank the student for speaking up and reassure them it is not their fault.',
      'Avoid telling a child to "just ignore it" or "fight back."',
      'Collaborate with the student on who to contact and keep them informed of steps.',
    ],
  ),
];

const List<FaqItem> faqItems = [
  FaqItem(
    question: 'Does StandUpa automatically send my incident records to my school?',
    answer:
        'No. Everything you type in StandUpa stays privately on your own phone. Nothing is ever uploaded or shared unless you explicitly tap Copy/Share yourself.',
  ),
  FaqItem(
    question: 'Can I use StandUpa without creating an account?',
    answer:
        'Yes. You can choose "Continue as Guest" on the login screen and access all awareness modules, checklists, incident logs, and personal notes.',
  ),
  FaqItem(
    question: 'How do I protect my saved incident notes if someone borrows my phone?',
    answer:
        'Go to My Space -> Profile & Settings -> Privacy PIN Lock and set a 4-digit PIN. Your Personal Reference and Incident records will stay locked until you enter your PIN.',
  ),
  FaqItem(
    question: 'What if the bullying only happened once — should I still note it down?',
    answer:
        'Yes. Even a single serious threat, physical push, or online post is worth documenting right away in case it happens again or needs follow-up.',
  ),
  FaqItem(
    question: 'Is StandUpa a legal service or a replacement for police/counselors?',
    answer:
        'No. StandUpa provides plain-language legal awareness and reporting preparation tools. Always involve trusted adults, school officials, counselors, or emergency helplines (1098 / 112) when help is needed.',
  ),
];
