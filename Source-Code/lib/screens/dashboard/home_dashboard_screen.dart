import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../providers/app_state.dart';
import '../awareness/bullying_awareness_screen.dart';
import '../awareness/know_your_rights_screen.dart';
import '../awareness/scenarios_quiz_screen.dart';
import '../personal/personal_reference_screen.dart';
import '../personal/profile_settings_screen.dart';
import '../prepare/checklist_screen.dart';
import '../prepare/incident_list_screen.dart';
import '../prepare/reporting_guide_screen.dart';
import '../support/help_resources_screen.dart';
import '../support/safety_support_screen.dart';

class HomeDashboardScreen extends StatelessWidget {
  final AppState appState;
  final ValueChanged<int> onSwitchTab;

  const HomeDashboardScreen({
    super.key,
    required this.appState,
    required this.onSwitchTab,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          IconButton(
            tooltip: 'Emergency & Safety Support',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const SafetySupportScreen()),
            ),
            icon: const Icon(
              Icons.health_and_safety_rounded,
              color: AppTheme.dangerRed,
            ),
          ),
          IconButton(
            tooltip: 'Profile & Settings',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => ProfileSettingsScreen(appState: appState),
              ),
            ),
            icon: const Icon(Icons.person_outline_rounded),
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          final user = appState.currentUser;
          final name = user?.displayName ?? 'Friend';
          final progress = appState.overallPreparationProgress;
          final pct = (progress * 100).round();
          final tipIndex =
              DateTime.now().day % AppConstants.dailySafetyTips.length;
          final dailyTip = AppConstants.dailySafetyTips[tipIndex];

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: AppTheme.brandGradient,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryBlue.withValues(alpha: 0.24),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hi, $name',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'You are not alone. Explore your rights, document facts calmly, and prepare safely.',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.92),
                        fontSize: 13.5,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Reporting Preparation Progress',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          '$pct%',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: progress,
                      backgroundColor: Colors.white.withValues(alpha: 0.26),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Colors.white,
                      ),
                      borderRadius: BorderRadius.circular(8),
                      minHeight: 8,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _MiniStatPill(
                          label:
                              '${appState.completedChecklistCount}/${appState.checklistItems.length} Checklist',
                        ),
                        const SizedBox(width: 8),
                        _MiniStatPill(
                          label: '${appState.incidents.length} Incidents',
                        ),
                        const SizedBox(width: 8),
                        _MiniStatPill(label: '${appState.notes.length} Notes'),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              if (user?.remindersEnabled ?? true) ...[
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppTheme.softSky.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.tips_and_updates_rounded,
                            color: AppTheme.softSky,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Safety Tip',
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: AppTheme.softSky,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                dailyTip,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
              Text(
                'Quick Access Modules',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.18,
                children: [
                  _QuickGridCard(
                    title: 'Bullying Awareness',
                    subtitle: '5 types & signs',
                    icon: Icons.visibility_rounded,
                    color: AppTheme.primaryBlue,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            BullyingAwarenessScreen(appState: appState),
                      ),
                    ),
                  ),
                  _QuickGridCard(
                    title: 'Know Your Rights',
                    subtitle: 'Rights & laws',
                    icon: Icons.gavel_rounded,
                    color: AppTheme.primaryPurple,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            KnowYourRightsScreen(appState: appState),
                      ),
                    ),
                  ),
                  _QuickGridCard(
                    title: 'Reporting Prep',
                    subtitle: '8 steps & formats',
                    icon: Icons.menu_book_rounded,
                    color: AppTheme.softSky,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            ReportingGuideScreen(appState: appState),
                      ),
                    ),
                  ),
                  _QuickGridCard(
                    title: 'Incident Log',
                    subtitle: '${appState.incidents.length} saved records',
                    icon: Icons.note_alt_rounded,
                    color: const Color(0xFF4F46E5),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => IncidentListScreen(appState: appState),
                      ),
                    ),
                  ),
                  _QuickGridCard(
                    title: 'Prep Checklist',
                    subtitle:
                        '${appState.completedChecklistCount}/${appState.checklistItems.length} done',
                    icon: Icons.checklist_rounded,
                    color: AppTheme.successGreen,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ChecklistScreen(appState: appState),
                      ),
                    ),
                  ),
                  _QuickGridCard(
                    title: 'Scenarios & Quiz',
                    subtitle: 'Practice & test',
                    icon: Icons.quiz_rounded,
                    color: AppTheme.warningAmber,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ScenariosQuizScreen(appState: appState),
                      ),
                    ),
                  ),
                  _QuickGridCard(
                    title: 'Safety & Helplines',
                    subtitle: '1098 • 112 • 1930',
                    icon: Icons.health_and_safety_rounded,
                    color: AppTheme.dangerRed,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const SafetySupportScreen(),
                      ),
                    ),
                  ),
                  _QuickGridCard(
                    title: 'My Reference',
                    subtitle: 'Notes & bookmarks',
                    icon: Icons.folder_shared_rounded,
                    color: const Color(0xFF0D9488),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            PersonalReferenceScreen(appState: appState),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppTheme.primaryPurple.withValues(
                      alpha: 0.14,
                    ),
                    child: const Icon(
                      Icons.help_outline_rounded,
                      color: AppTheme.primaryPurple,
                    ),
                  ),
                  title: const Text(
                    'Help, FAQs & Official Resources',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: const Text(
                    'Government portals (NCPCR, Cyber Crime, CBSE) & student guides',
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => HelpResourcesScreen(appState: appState),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _MiniStatPill extends StatelessWidget {
  final String label;

  const _MiniStatPill({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _QuickGridCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _QuickGridCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              const Spacer(),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
