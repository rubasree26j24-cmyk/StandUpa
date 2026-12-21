import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_theme.dart';
import '../../providers/app_state.dart';
import '../../widgets/module_card.dart';
import 'bullying_awareness_screen.dart';
import 'know_your_rights_screen.dart';
import 'scenarios_quiz_screen.dart';

class LearnHubScreen extends StatelessWidget {
  final AppState appState;

  const LearnHubScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Learn & Rights')),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Understand Bullying & Student Rights',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Explore plain-language lessons, Indian legal protections, and interactive scenarios.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.72),
                ),
              ),
              const SizedBox(height: 16),
              ModuleCard(
                title: 'Bullying Awareness',
                subtitle:
                    'Physical, Verbal, Social, Emotional & Cyberbullying with examples and warning signs.',
                icon: Icons.visibility_rounded,
                color: AppTheme.primaryBlue,
                badgeText: '${appState.completedAwarenessIds.length}/5',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) =>
                        BullyingAwarenessScreen(appState: appState),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              ModuleCard(
                title: 'Know Your Rights',
                subtitle:
                    'Student rights, school anti-bullying duties, Indian legal protections & simple glossary.',
                icon: Icons.gavel_rounded,
                color: AppTheme.primaryPurple,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => KnowYourRightsScreen(appState: appState),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              ModuleCard(
                title: 'Real-Life Scenarios & Quiz',
                subtitle:
                    'Practice real school situations, see preparation steps, and test your knowledge.',
                icon: Icons.quiz_rounded,
                color: AppTheme.softSky,
                badgeText: appState.lastQuizScore != null
                    ? 'Score ${appState.lastQuizScore}/6'
                    : '${appState.completedScenarioIds.length}/4',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ScenariosQuizScreen(appState: appState),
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
