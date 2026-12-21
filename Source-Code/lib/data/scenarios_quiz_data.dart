import '../models/awareness_content.dart';
import '../models/incident_record.dart';

const List<ScenarioItem> realLifeScenarios = [
  ScenarioItem(
    id: 'scn_cyber_meme',
    title: 'The Mocked Photo in the Class Chat',
    bullyingType: BullyingType.cyber,
    situation:
        'After a school sports day, two students edit a photo of Aarav into an embarrassing meme and share it in a 40-person class messaging group. Several students reply with laughing emojis, and Aarav feels scared to go to school tomorrow.',
    whyHarmful:
        'Sharing edited photos without consent humiliates the student in front of peers, causes lasting anxiety, and may violate privacy and online harassment rules under the IT Act and school cyber-safety policies.',
    appropriateActions: [
      'Do not insult them back or delete the chat immediately.',
      'Take screenshots showing the meme, sender name/number, and group details.',
      'Show the screenshots to parents/guardians and report the message inside the app.',
    ],
    reportingPrepSteps: [
      'Log the incident in StandUpa with date, platform name, and sender details.',
      'List classmates who witnessed the group post.',
      'Submit a written complaint with parents to the Class Teacher / Anti-Bullying Committee, and block the harassers.',
    ],
  ),
  ScenarioItem(
    id: 'scn_corridor_push',
    title: 'Blocked in the Corridor Every Lunch Break',
    bullyingType: BullyingType.physical,
    situation:
        'For the past week, an older student has been pushing Meera against the lockers near the staircase during lunch break and knocking her tiffin box out of her hands while telling her not to tell anyone.',
    whyHarmful:
        'Physical intimidation and damaging belongings create a genuine safety hazard and fear of injury. Keeping silent out of fear only allows the pattern to escalate.',
    appropriateActions: [
      'Walk with a friend or stay in supervised areas near staff rooms during breaks.',
      'Tell a parent, class teacher, or school counselor the same day.',
      'Take a photo of damaged items or note any scrapes/bruises.',
    ],
    reportingPrepSteps: [
      'Write down every date, exact time (e.g., 1:10 PM), and exact staircase location.',
      'Note nearby witnesses or whether corridor CCTV covers that area.',
      'Ask parents to join a meeting with the Principal to request break-time supervision.',
    ],
  ),
  ScenarioItem(
    id: 'scn_group_exclusion',
    title: 'Left Out & Rumors Before Group Projects',
    bullyingType: BullyingType.social,
    situation:
        'Whenever group projects are announced, a group of students whispers that Kabir "copies everything" and tells everyone else not to pair with him. When Kabir sits near them, they pack up and move away.',
    whyHarmful:
        'Targeted social exclusion and false rumors isolate a student, damage academic participation, and cause emotional distress—even without physical hitting.',
    appropriateActions: [
      'Speak calmly with the subject teacher about fair group assignment.',
      'Reach out to supportive classmates outside that group or a school counselor.',
      'Remind yourself that rumors do not define your worth.',
    ],
    reportingPrepSteps: [
      'Document specific dates when exclusion or rumor statements happened.',
      'Record names of students who spread the rumor or witnessed it.',
      'Prepare a calm note for the teacher and counselor asking for supportive classroom placement.',
    ],
  ),
  ScenarioItem(
    id: 'scn_verbal_bus',
    title: 'Daily Name-Calling on the School Bus',
    bullyingType: BullyingType.verbal,
    situation:
        'Every morning on Bus Route 4, two students loudly mock Rhea’s accent and laugh whenever she answers the bus attendant. Rhea now pretends to have a stomachache to skip school.',
    whyHarmful:
        'Repeated verbal mockery erodes self-confidence and affects attendance and mental health. School buses are part of the school’s duty of care.',
    appropriateActions: [
      'Sit near the bus attendant or driver for immediate safety.',
      'Tell parents why skipping school feels tempting so they can help.',
      'Avoid arguing back loudly while on a moving bus.',
    ],
    reportingPrepSteps: [
      'Note the bus route number, seat area, dates, and exact phrases used.',
      'Include the bus attendant’s name as a potential witness.',
      'Share the prepared summary with the Transport In-Charge and Class Teacher.',
    ],
  ),
];

const List<QuizQuestion> awarenessQuizQuestions = [
  QuizQuestion(
    id: 'q1',
    question:
        'What is the FIRST smart step to take if you receive an abusive or threatening message in a class chat?',
    options: [
      'Delete the whole chat immediately so nobody sees it',
      'Reply with harsh insults to defend yourself',
      'Take clear screenshots showing the sender, text, and timestamp before blocking',
      'Keep it secret and hope it stops on its own',
    ],
    correctIndex: 2,
    explanation:
        'Saving clear screenshots preserves proof (sender identity, exact words, date/time) so adults or authorities can act effectively.',
  ),
  QuizQuestion(
    id: 'q2',
    question:
        'Which of these best describes Social (Relational) Bullying?',
    options: [
      'Accidentally bumping into someone in a crowded hallway once',
      'Repeatedly spreading rumors and telling classmates to exclude someone',
      'Disagreeing politely during a school debate',
      'Forgetting to bring a notebook to class',
    ],
    correctIndex: 1,
    explanation:
        'Social bullying involves intentionally harming someone’s friendships or reputation through exclusion, gossip, or rumors.',
  ),
  QuizQuestion(
    id: 'q3',
    question:
        'Why is recording the exact date, time, and location important when preparing a bullying report?',
    options: [
      'It helps teachers check class schedules, bus logs, or witnesses accurately',
      'Only lawyers are allowed to write dates down',
      'It guarantees the bully is expelled immediately',
      'It is only needed for physical injuries',
    ],
    correctIndex: 0,
    explanation:
        'Specific dates, times, and places make your report factual and easy for school staff or counselors to verify and follow up on.',
  ),
  QuizQuestion(
    id: 'q4',
    question:
        'In India, what is the national emergency helpline specifically dedicated to children in distress?',
    options: ['1900', '1098 (Childline)', '101', '1444'],
    correctIndex: 1,
    explanation:
        '1098 is India’s 24/7 toll-free Childline helpline for children needing protection, counseling, or emergency help (and 112 is general emergency).',
  ),
  QuizQuestion(
    id: 'q5',
    question:
        'Does reading legal awareness information in StandUpa replace speaking with a trusted adult or professional?',
    options: [
      'Yes, an app replaces parents and counselors completely',
      'No — StandUpa provides plain-language educational preparation, not personalized legal advice',
      'Only if you are in high school',
      'Yes, once you finish the quiz',
    ],
    correctIndex: 1,
    explanation:
        'StandUpa is an educational and organizational tool. Real incidents should always involve trusted adults, school officials, or qualified professionals when needed.',
  ),
  QuizQuestion(
    id: 'q6',
    question:
        'What should you do if a student is in immediate physical danger at school or outside?',
    options: [
      'Wait until the weekend to fill out a form',
      'Move to a safe public/supervised place and alert a nearby adult or call 112 / 1098',
      'Try to fight back alone',
      'Turn off your phone and walk to an isolated area',
    ],
    correctIndex: 1,
    explanation:
        'Immediate physical safety always comes first: move toward trusted adults or safe public spaces and call 112 or 1098.',
  ),
];
