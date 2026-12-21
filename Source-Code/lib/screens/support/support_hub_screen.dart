import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';
import '../../providers/app_state.dart';
import '../../widgets/module_card.dart';
import 'advisor_complaints_inbox_screen.dart';
import 'help_resources_screen.dart';
import 'safety_support_screen.dart';
import '../prepare/submit_complaint_screen.dart';

class SupportHubScreen extends StatelessWidget {
  final AppState appState;

  const SupportHubScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Safety & Help')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Trusted People, Helplines & Official Resources',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Find immediate safety guidance, school reporting channels, and government portals.',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.72),
            ),
          ),
          const SizedBox(height: 16),
          ModuleCard(
            title: 'Safety & Support',
            subtitle: 'Immediate danger steps, emergency helplines (1098, 112, 1930) & trusted adult guide.',
            icon: Icons.health_and_safety_rounded,
            color: AppTheme.dangerRed,
            badgeText: 'Urgent Help',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const SafetySupportScreen()),
            ),
          ),
          const SizedBox(height: 12),
          ModuleCard(
            title: 'Help & Resources',
            subtitle: 'FAQs, student & parent awareness articles, official government links & app guide.',
            icon: Icons.help_center_rounded,
            color: AppTheme.primaryBlue,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => HelpResourcesScreen(appState: appState),
              ),
            ),
          ),
          if (appState.currentUser?.role == 'Class Advisor') ...[
            ModuleCard(
              title: 'Complaint Inbox',
              subtitle: 'View submitted student complaints and update their review status.',
              icon: Icons.inbox_rounded,
              color: AppTheme.primaryPurple,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const AdvisorComplaintsInboxScreen(),
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
          ModuleCard(
            title: 'Submit Complaint',
            subtitle:
                'Send a complaint securely to your assigned Class Advisor.',
            icon: Icons.report_problem_rounded,
            color: AppTheme.primaryPurple,
            badgeText: 'Send to Advisor',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => SubmitComplaintScreen(appState: appState),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
