import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';
import '../../providers/app_state.dart';
import '../../widgets/module_card.dart';
import 'checklist_screen.dart';
import 'incident_list_screen.dart';
import 'reporting_guide_screen.dart';
import 'submit_complaint_screen.dart';

class PrepareHubScreen extends StatelessWidget {
  final AppState appState;

  const PrepareHubScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Prepare to Report')),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Organize Facts & Readiness Steps',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Follow the preparation guide, maintain private incident records, and complete your readiness checklist.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.72),
                ),
              ),
              const SizedBox(height: 16),
              ModuleCard(
                title: 'Reporting Preparation Guide',
                subtitle: '8 step-by-step preparation instructions plus copyable sample report formats.',
                icon: Icons.menu_book_rounded,
                color: AppTheme.primaryBlue,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ReportingGuideScreen(appState: appState),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              ModuleCard(
                title: 'Incident Documentation',
                subtitle: 'Create, edit, view, and delete private records with dates, witnesses & evidence.',
                icon: Icons.note_alt_rounded,
                color: AppTheme.primaryPurple,
                badgeText: '${appState.incidents.length} saved',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => IncidentListScreen(appState: appState),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              ModuleCard(
                title: 'Interactive Preparation Checklist',
                subtitle: 'Guided questions, readiness tasks, progress tracking & next-step tips.',
                icon: Icons.checklist_rounded,
                color: AppTheme.successGreen,
                badgeText:
                    '${appState.completedChecklistCount}/${appState.checklistItems.length}',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ChecklistScreen(appState: appState),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              if (appState.currentUser?.role == 'Student') ...[
                ModuleCard(
                  title: 'Submit Complaint to Class Advisor',
                  subtitle: 'Send the complaint securely to the assigned class advisor and track its status.',
                  icon: Icons.send_rounded,
                  color: AppTheme.primaryPurple,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => SubmitComplaintScreen(appState: appState),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              ModuleCard(
                title: 'Submit a Complaint',
                subtitle: 'File a complaint regarding an incident or report.',
                icon: Icons.report_problem_rounded,
                color: AppTheme.dangerRed,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => SubmitComplaintScreen(appState: appState),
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
