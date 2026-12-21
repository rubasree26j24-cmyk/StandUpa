import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_theme.dart';
import '../../providers/app_state.dart';
import '../../widgets/module_card.dart';
import 'personal_reference_screen.dart';
import 'profile_settings_screen.dart';

class PersonalSpaceHubScreen extends StatelessWidget {
  final AppState appState;

  const PersonalSpaceHubScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('My Space')),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          final user = appState.currentUser;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Private Dashboard & Settings',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Access your bookmarked rights, private notes, saved incidents, and privacy controls.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.72),
                ),
              ),
              const SizedBox(height: 16),
              ModuleCard(
                title: 'My Personal Reference',
                subtitle:
                    'Saved legal bookmarks, personal notes, incident records & activity progress.',
                icon: Icons.folder_shared_rounded,
                color: AppTheme.primaryPurple,
                badgeText: (user?.pinLockEnabled ?? false) ? 'PIN Protected' : null,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) =>
                        PersonalReferenceScreen(appState: appState),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              ModuleCard(
                title: 'Profile & Settings',
                subtitle:
                    'Edit profile, Privacy PIN lock, Light/Dark theme, About & Privacy Policy.',
                icon: Icons.settings_rounded,
                color: AppTheme.primaryBlue,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ProfileSettingsScreen(appState: appState),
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
