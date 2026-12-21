import 'package:material_ui/material_ui.dart';

import '../models/awareness_content.dart';
import '../models/checklist_item.dart';

const List<ReportingStep> reportingPrepSteps = [
  ReportingStep(
    stepNumber: 1,
    title: 'Identify & Describe the Incident',
    summary: 'Name what type of bullying occurred and stick to clear, factual events.',
    actionTips: [
      'Note whether it was physical, verbal, social, emotional, or cyberbullying.',
      'Focus on observable actions and exact words rather than guessing motives.',
    ],
    exampleSnippet: 'Verbal & Social Bullying: Three classmates repeatedly mocked my speech during group work and told others not to sit with me.',
    icon: Icons.fact_check_rounded,
  ),
  ReportingStep(
    stepNumber: 2,
    title: 'Record Exact Date, Time & Location',
    summary: 'Specific dates and places help school staff check timetables, seating, or CCTV.',
    actionTips: [
      'Write down the day, approximate time (e.g. lunch break, 1:15 PM), and exact place.',
      'If it happened multiple times, list each date in chronological order.',
    ],
    exampleSnippet: 'Date: 14 Dec, 1:15 PM (Lunch Break) — Location: Ground floor corridor near Science Lab.',
    icon: Icons.event_note_rounded,
  ),
  ReportingStep(
    stepNumber: 3,
    title: 'Document What Happened Clearly',
    summary: 'Write a short, step-by-step account while the memory is fresh.',
    actionTips: [
      'Include what started the incident, what was said or done, and how you responded.',
      'Note any impact (for example, missed class, damaged item, or emotional distress).',
    ],
    exampleSnippet: 'While walking to the lab, Student A blocked the doorway and pushed my bag to the floor while others laughed.',
    icon: Icons.edit_document,
  ),
  ReportingStep(
    stepNumber: 4,
    title: 'Identify Witnesses',
    summary: 'List anyone who saw or heard the incident, including classmates or staff.',
    actionTips: [
      'Write full names and class/section of classmates or nearby teachers.',
      'Even if a bystander stayed quiet, note that they were present.',
    ],
    exampleSnippet: 'Witnesses: Riya Sharma (Class 8B) and Mr. Verma (lab assistant walking past the corridor).',
    icon: Icons.people_outline_rounded,
  ),
  ReportingStep(
    stepNumber: 5,
    title: 'Organize Available Evidence',
    summary: 'Save digital or physical proof safely without altering it.',
    actionTips: [
      'For cyberbullying, take full-screen screenshots showing username, date, and message.',
      'Keep torn notebooks, threatening notes, or photos of damaged belongings.',
    ],
    exampleSnippet: 'Evidence: 3 screenshots from "Class 8 Study Group" saved on phone; torn English notebook kept in folder.',
    icon: Icons.folder_special_rounded,
  ),
  ReportingStep(
    stepNumber: 6,
    title: 'Identify Trusted Adults',
    summary:
        'Choose safe people who can support and accompany you when reporting.',
    actionTips: [
      'Start with a parent/guardian, class teacher, school counselor, or trusted relative.',
      'Ask a parent or trusted adult to attend school meetings with you if you feel nervous.',
    ],
    exampleSnippet: 'Trusted Adults: Mother (will join meeting) and Ms. Nair (School Counselor).',
    icon: Icons.support_agent_rounded,
  ),
  ReportingStep(
    stepNumber: 7,
    title: 'Understand Whom to Approach',
    summary: 'Follow the school’s escalation path—and know external options if nothing changes.',
    actionTips: [
      'Level 1: Class teacher or school counselor for immediate classroom support.',
      'Level 2: Principal / School Anti-Bullying Committee with a written summary.',
      'Level 3: School management, Childline (1098), NCPCR, or Cyber Crime (1930) for serious/unresolved cases.',
    ],
    exampleSnippet: 'Submission path: Class Teacher -> School Counselor -> Written note to Principal / Anti-Bullying Committee.',
    icon: Icons.account_tree_rounded,
  ),
  ReportingStep(
    stepNumber: 8,
    title: 'Prepare a Clear Written Report',
    summary: 'Combine your timeline, evidence list, and requested safety support in one calm note.',
    actionTips: [
      'Keep a copy (or photo) of every written report you submit.',
      'State clearly what help you need (e.g., seat change, supervision, counseling, stopping online abuse).',
    ],
    exampleSnippet: 'Request: Please help stop the harassment, check corridor supervision during lunch, and ensure safe seating.',
    icon: Icons.assignment_turned_in_rounded,
  ),
];

const List<ReportTemplate> sampleReportTemplates = [
  ReportTemplate(
    id: 'template_school',
    title: 'Written Report to Class Teacher / Principal',
    audience: 'For School Anti-Bullying Committee or Principal',
    body: '''
Subject: Request for Support Regarding Repeated Bullying Incidents

Respected Sir / Ma'am,

I am writing (with my parent/guardian) to bring to your attention repeated bullying incidents involving [Name/Class of student(s), if known].

Summary of Incident(s):
- Date & Time: [Insert Date & Time]
- Location: [Insert Classroom / Corridor / Bus / Playground]
- Type of Bullying: [Physical / Verbal / Social / Emotional / Cyberbullying]
- Details: [Describe clearly what happened and exact words or actions]
- Witnesses: [Names of classmates/staff present, if any]
- Evidence Attached: [Screenshots / damaged item / written log]

Request for Support:
I request the school to look into this matter confidentially, ensure my safety from further harassment or retaliation, and help restore a safe learning environment.

Thank you,
[Your Name & Class/Section]
[Parent/Guardian Name & Contact]
[Date]
''',
  ),
  ReportTemplate(
    id: 'template_cyber',
    title: 'Cyberbullying Incident & Evidence Note',
    audience: 'For Parent, School Counselor, or Cyber Cell (cybercrime.gov.in)',
    body: '''
Cyberbullying Incident Record

- Platform / App Used: [WhatsApp / Instagram / School Portal / Gaming Chat]
- Account Handle / Phone Number: [Insert handle or number]
- Date(s) & Time(s): [Insert timestamps]
- Summary of Content: [Abusive messages / edited photos / threats / impersonation]
- Saved Evidence: [Number of screenshots saved with timestamps and URLs]
- Action Taken So Far: [Blocked account, did not reply, reported in-app, informed parent]

Requested Help:
Assistance in stopping the online harassment, notifying school authorities if classmates are involved, and preserving safety.
''',
  ),
  ReportTemplate(
    id: 'template_parent_talk',
    title: 'Conversation Starter for Talking to a Trusted Adult',
    audience: 'For telling a Parent, Guardian, or Counselor',
    body: '''
"I need to share something difficult that has been happening at school / online, and I need your help figuring out the next step.

It started around [Date]. What happened is [brief summary]. I wrote down the dates and saved [screenshots/notes] in my StandUpa personal reference.

Can we read my notes together and decide whom at school we should speak with?"
''',
  ),
  ReportTemplate(
    id: 'template_class_advisor',
    title: 'Complaint to Class Advisor',
    audience: 'For your Class Advisor',
    body: '''
Subject: Complaint about Repeated Bullying — Request for Support

Dear [Class Advisor Name],

I am [Student Name], a student of [Class/Section]. I would like to report a bullying incident that has affected my safety and learning.

Incident Details:
- Date & Time: [Insert Date & Time]
- Location: [Classroom / Corridor / Bus / Playground / Online]
- Students/Persons Involved: [Names or descriptions]
- What Happened: [Describe the exact words or actions calmly and factually]
- Witnesses: [Names/classes of classmates or staff]
- Evidence: [Screenshots / photographs / written notes]

Requested Support:
Please investigate this complaint confidentially, ensure I am protected from further harassment or retaliation, and let me know the next steps. I would appreciate support such as [seat change / supervision / counseling / stopping online abuse].

Thank you,
[Student Name]
[Class/Section]
[Date]
''',
  ),
];

const List<ChecklistItem> defaultChecklistItems = [
  ChecklistItem(
    id: 'chk_safe_now',
    stepNumber: 1,
    title: 'Check Immediate Physical Safety',
    guidedQuestion: 'Am I in a safe place right now away from the bully?',
    instruction: 'Before preparing paperwork, make sure you are physically safe. Stay near trusted peers, family, or teachers.',
    nextStepHint: 'If there is immediate physical danger, go to the Safety & Support tab and call 112 or 1098.',
  ),
  ChecklistItem(
    id: 'chk_name_type',
    stepNumber: 2,
    title: 'Identify the Bullying Type',
    guidedQuestion: 'Can I label what happened (physical, verbal, social, emotional, or cyber)?',
    instruction: 'Naming the pattern helps adults understand the seriousness and respond appropriately.',
    nextStepHint:
        'Review Bullying Awareness if multiple types happened together.',
  ),
  ChecklistItem(
    id: 'chk_log_details',
    stepNumber: 3,
    title: 'Record Date, Time, Location & Facts',
    guidedQuestion:
        'Have I written down when, where, and exactly what happened?',
    instruction: 'Use the Incident Documentation tool to save factual details while they are fresh.',
    nextStepHint:
        'Open Incident Documentation to create or update your private record.',
  ),
  ChecklistItem(
    id: 'chk_witnesses',
    stepNumber: 4,
    title: 'List Potential Witnesses',
    guidedQuestion:
        'Did any classmates, bus staff, or teachers see or hear it?',
    instruction: 'Write down names and classes of anyone nearby—even if they did not intervene at the time.',
    nextStepHint: 'Add witness names inside your incident record notes.',
  ),
  ChecklistItem(
    id: 'chk_evidence',
    stepNumber: 5,
    title: 'Preserve Evidence Safely',
    guidedQuestion: 'Have I saved screenshots, photos, or damaged items without editing them?',
    instruction: 'Do not delete hurtful chats yet; take clear screenshots with profile names and timestamps visible.',
    nextStepHint: 'List where your screenshots or physical items are stored in Evidence References.',
  ),
  ChecklistItem(
    id: 'chk_trusted_adult',
    stepNumber: 6,
    title: 'Choose a Trusted Adult to Tell',
    guidedQuestion: 'Who is the safest adult I can share this with first (parent, counselor, teacher)?',
    instruction: 'Having an adult beside you makes reporting much easier and helps ensure follow-up.',
    nextStepHint: 'Use the Conversation Starter sample template if starting the talk feels hard.',
  ),
  ChecklistItem(
    id: 'chk_draft_report',
    stepNumber: 7,
    title: 'Prepare Your Clear Written Summary',
    guidedQuestion:
        'Do I have a calm, structured report ready to read or hand over?',
    instruction: 'Use your documented incident summary or a StandUpa report template so nothing important is forgotten.',
    nextStepHint:
        'Keep a copy of the final report and note the date you shared it.',
  ),
];
