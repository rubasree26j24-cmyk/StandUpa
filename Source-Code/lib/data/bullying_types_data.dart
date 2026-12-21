import 'package:material_ui/material_ui.dart';
import '../models/awareness_content.dart';
import '../models/incident_record.dart';

const List<BullyingCategoryInfo> bullyingCategories = [
  BullyingCategoryInfo(
    id: 'physical',
    type: BullyingType.physical,
    title: 'Physical Bullying',
    shortSummary:
        'Hurting someone’s body or damaging, hiding, or taking their personal belongings.',
    definition:
        'Physical bullying happens when someone repeatedly uses physical force to scare, hurt, or control another student. It also includes damaging or stealing school supplies, bags, or lunch.',
    examples: [
      'Pushing, tripping, hitting, or blocking someone in school corridors or buses.',
      'Throwing, hiding, or tearing a classmate’s notebooks, bag, or spectacles.',
      'Forcing someone to hand over lunch money or personal items.',
    ],
    warningSigns: [
      'Unexplained bruises, torn uniforms, or missing books and items.',
      'Avoiding crowded hallways, playgrounds, washrooms, or the school bus.',
      'Wanting to stay near teachers or arriving late/leaving early to avoid someone.',
    ],
    quickAction:
        'Move immediately to a safe area near a teacher, staff member, or trusted peers. Do not retaliate physically; document injuries or damaged property right away.',
    accentColor: Color(0xFFDC2626),
    icon: Icons.pan_tool_rounded,
  ),
  BullyingCategoryInfo(
    id: 'verbal',
    type: BullyingType.verbal,
    title: 'Verbal Bullying',
    shortSummary:
        'Repeated hurtful teasing, name-calling, insults, mockery, or threats.',
    definition:
        'Verbal bullying uses spoken or written words to humiliate, intimidate, or make a student feel unsafe. Even when called "just a joke," repeated targeted insults are bullying.',
    examples: [
      'Mocking someone’s accent, appearance, grades, family background, or disability.',
      'Calling hurtful nicknames in class or shouting insults in front of others.',
      'Threatening to harm someone or get them in trouble if they speak up.',
    ],
    warningSigns: [
      'Suddenly feeling anxious before class presentations or group periods.',
      'Withdrawing from class participation or fearing certain students’ voices.',
      'Low self-confidence or repeating negative labels about oneself.',
    ],
    quickAction:
        'Write down the exact words used, who said them, the time, and who heard them. Exact quotes make school reports much stronger.',
    accentColor: Color(0xFF2563EB),
    icon: Icons.record_voice_over_rounded,
  ),
  BullyingCategoryInfo(
    id: 'social',
    type: BullyingType.social,
    title: 'Social (Relational) Bullying',
    shortSummary:
        'Deliberately leaving someone out, spreading rumors, or harming friendships.',
    definition:
        'Social bullying harms a student’s reputation or relationships. It often happens quietly through exclusion, gossip, or turning a peer group against one person.',
    examples: [
      'Intentionally excluding someone from lunch tables, group projects, or sports teams.',
      'Spreading false rumors or embarrassing secrets around school.',
      'Telling others "don’t talk to them" or mocking someone whenever they join a group.',
    ],
    warningSigns: [
      'Eating lunch alone suddenly or losing friends without explanation.',
      'Classmates whispering or laughing whenever a student walks past.',
      'Reluctance to attend school events, clubs, or group activities.',
    ],
    quickAction:
        'Track patterns of exclusion or rumor-spreading with dates and witnesses, and speak with a class teacher or school counselor.',
    accentColor: Color(0xFF7C3AED),
    icon: Icons.groups_rounded,
  ),
  BullyingCategoryInfo(
    id: 'emotional',
    type: BullyingType.emotional,
    title: 'Emotional Bullying',
    shortSummary:
        'Manipulating, intimidating, or wearing down someone’s feelings and confidence.',
    definition:
        'Emotional bullying targets how a student feels inside—using intimidation, silent treatment, guilt-tripping, or constant put-downs to make them feel powerless or worthless.',
    examples: [
      'Using glare, intimidating gestures, or "silent treatment" to control a classmate.',
      'Forcing a student to do someone else’s homework out of fear of rejection.',
      'Repeatedly belittling someone’s efforts so they stop trying.',
    ],
    warningSigns: [
      'Frequent headaches, stomachaches, or trouble sleeping before school days.',
      'Sudden drop in grades or loss of interest in favorite hobbies.',
      'Feeling trapped, overly apologetic, or afraid of making small mistakes.',
    ],
    quickAction:
        'Remember that emotional harm is real and valid. Talk to a parent, school counselor, or trusted teacher even if there is no physical bruise.',
    accentColor: Color(0xFF0D9488),
    icon: Icons.psychology_alt_rounded,
  ),
  BullyingCategoryInfo(
    id: 'cyber',
    type: BullyingType.cyber,
    title: 'Cyberbullying',
    shortSummary:
        'Harassing, threatening, impersonating, or shaming someone using phones or the internet.',
    definition:
        'Cyberbullying happens through messaging apps, social media, online games, or emails. Because digital content spreads fast and reaches home, it can feel inescapable without help.',
    examples: [
      'Sending abusive messages, threats, or hateful comments in class WhatsApp or chat groups.',
      'Posting edited photos, memes, or private videos without permission.',
      'Creating fake profiles to embarrass someone or locking them out of group chats.',
    ],
    warningSigns: [
      'Feeling upset, panicky, or secretive right after checking a phone or tablet.',
      'Suddenly deleting social accounts or avoiding digital class groups.',
      'Receiving repeated anonymous calls, messages, or tagged posts.',
    ],
    quickAction:
        'Do NOT reply or delete the messages yet. Take full screenshots showing the sender’s profile, message text, and date/time, then block and tell a trusted adult.',
    accentColor: Color(0xFF0284C7),
    icon: Icons.phonelink_lock_rounded,
  ),
];
