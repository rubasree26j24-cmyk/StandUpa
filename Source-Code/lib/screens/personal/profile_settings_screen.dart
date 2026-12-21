import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/validators.dart';
import '../../providers/app_state.dart';
import '../../widgets/pin_lock_dialog.dart';
import '../../widgets/standupa_logo.dart';

class ProfileSettingsScreen extends StatelessWidget {
  final AppState appState;

  const ProfileSettingsScreen({super.key, required this.appState});

  Future<void> _editProfile(BuildContext context) async {
    final user = appState.currentUser;
    if (user == null) return;
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController(text: user.displayName);
    final schoolCtrl = TextEditingController(text: user.gradeOrSchoolNote);
    final advisorNameCtrl = TextEditingController(text: user.classAdvisorName);
    final advisorContactCtrl = TextEditingController(
      text: user.classAdvisorContact,
    );
    final advisorUidCtrl = TextEditingController(text: user.classAdvisorUid);
    final advisorEmailCtrl = TextEditingController(
      text: user.classAdvisorEmail,
    );
    String role = AppConstants.userRoles.contains(user.role)
        ? user.role
        : AppConstants.userRoles.first;

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Edit Profile'),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: nameCtrl,
                    validator: (v) =>
                        Validators.minLength(v, 2, label: 'Display name'),
                    decoration: const InputDecoration(
                      labelText: 'Display Name',
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: role,
                    decoration: const InputDecoration(labelText: 'Role'),
                    items: AppConstants.userRoles
                        .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setLocal(() => role = v);
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: schoolCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Class / Grade (Optional)',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: advisorNameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Class Advisor Name (Optional)',
                      hintText: 'e.g., Ms. Nair',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: advisorContactCtrl,
                    keyboardType: TextInputType.text,
                    decoration: const InputDecoration(
                      labelText: 'Class Advisor Contact (Optional)',
                      hintText: 'Email or phone number',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: advisorUidCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Class Advisor Account ID (Optional)',
                      hintText: 'Firebase advisor UID',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: advisorEmailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Class Advisor Email (Optional)',
                      hintText: 'advisor@school.example',
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                if (formKey.currentState?.validate() ?? false) {
                  Navigator.of(ctx).pop(true);
                }
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );

    if (saved == true) {
      await appState.updateProfile(
        displayName: nameCtrl.text,
        role: role,
        gradeOrSchoolNote: schoolCtrl.text,
        classAdvisorName: advisorNameCtrl.text,
        classAdvisorContact: advisorContactCtrl.text,
        classAdvisorUid: advisorUidCtrl.text,
        classAdvisorEmail: advisorEmailCtrl.text,
      );
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Profile updated.'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }

    nameCtrl.dispose();
    schoolCtrl.dispose();
    advisorNameCtrl.dispose();
    advisorContactCtrl.dispose();
    advisorUidCtrl.dispose();
    advisorEmailCtrl.dispose();
  }

  Future<void> _togglePin(BuildContext context, bool enable) async {
    if (enable) {
      final pin = await showSetPinDialog(context);
      if (pin != null) {
        await appState.enablePinLock(pin);
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('4-digit Privacy PIN enabled.'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      }
    } else {
      await appState.disablePinLock();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Privacy PIN disabled.'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  Future<void> _confirmClearAll(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete All Personal Records?'),
        content: const Text(
          'This will permanently erase all saved incident records, personal notes, bookmarks, and checklist progress for this profile on this device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppTheme.dangerRed),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Erase Data'),
          ),
        ],
      ),
    );
    if (ok == true) {
      await appState.clearAllPersonalData();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('All personal records cleared from this device.'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  void _showPolicyDialog(BuildContext context, String title, String content) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(
          child: Text(content, style: const TextStyle(height: 1.45)),
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Profile & Settings')),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          final user = appState.currentUser;
          if (user == null) return const SizedBox.shrink();

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: AppTheme.primaryBlue.withValues(
                          alpha: 0.14,
                        ),
                        child: Text(
                          user.displayName.isEmpty
                              ? 'S'
                              : user.displayName[0].toUpperCase(),
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.primaryBlue,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user.displayName,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              user.isGuest
                                  ? 'Guest Mode • ${user.role}'
                                  : '@${user.username} • ${user.role}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurface.withValues(
                                  alpha: 0.7,
                                ),
                              ),
                            ),
                            if (user.gradeOrSchoolNote.isNotEmpty)
                              Text(
                                user.gradeOrSchoolNote,
                                style: theme.textTheme.bodySmall,
                              ),
                            if (user.classAdvisorName.isNotEmpty)
                              Text(
                                'Class Advisor: ${user.classAdvisorName}',
                                style: theme.textTheme.bodySmall,
                              ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'Edit profile',
                        onPressed: () => _editProfile(context),
                        icon: const Icon(Icons.edit_rounded),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Privacy & Preferences',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Card(
                child: Column(
                  children: [
                    SwitchListTile(
                      secondary: const Icon(Icons.lock_outline_rounded),
                      title: const Text('Privacy PIN Lock'),
                      subtitle: const Text(
                        'Require a 4-digit PIN for Incident Records & Personal Notes',
                      ),
                      value: user.pinLockEnabled,
                      onChanged: (v) => _togglePin(context, v),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      secondary: const Icon(Icons.notifications_none_rounded),
                      title: const Text('Preparation Reminders'),
                      subtitle: const Text(
                        'Show helpful safety & readiness check-in highlights',
                      ),
                      value: user.remindersEnabled,
                      onChanged: appState.setRemindersEnabled,
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.palette_outlined),
                      title: const Text('App Theme'),
                      subtitle: const Text('Choose calming Light or Dark look'),
                      trailing: DropdownButton<String>(
                        value: user.themePreference,
                        underline: const SizedBox.shrink(),
                        items: const [
                          DropdownMenuItem(
                            value: 'light',
                            child: Text('Light'),
                          ),
                          DropdownMenuItem(value: 'dark', child: Text('Dark')),
                          DropdownMenuItem(
                            value: 'system',
                            child: Text('System'),
                          ),
                        ],
                        onChanged: (v) {
                          if (v != null) appState.setThemePreference(v);
                        },
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(
                        Icons.delete_sweep_outlined,
                        color: AppTheme.dangerRed,
                      ),
                      title: const Text(
                        'Clear All Saved Personal Records',
                        style: TextStyle(color: AppTheme.dangerRed),
                      ),
                      subtitle: const Text(
                        'Permanently delete local incidents, notes & progress',
                      ),
                      onTap: () => _confirmClearAll(context),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Information',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const StandUpaLogo(size: 36, showBorder: false),
                      title: const Text('About StandUpa'),
                      subtitle: const Text(
                        'Version ${AppConstants.appVersion} • School Bullying Reporting Preparation',
                      ),
                      onTap: () => _showPolicyDialog(
                        context,
                        'About StandUpa',
                        '${AppConstants.appTagline}\n\n'
                            'StandUpa is an educational legal-awareness application built to help students, parents, and educators recognize school bullying, understand rights and Indian child-protection references, document incidents privately, and prepare calm, factual reports.',
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.policy_outlined),
                      title: const Text('Terms & Privacy Policy'),
                      subtitle: const Text(
                        'Offline-first storage, no automatic sharing, educational disclaimer',
                      ),
                      onTap: () => _showPolicyDialog(
                        context,
                        'Terms & Privacy Policy',
                        '${AppConstants.privacyNotice}\n\n'
                            '${AppConstants.educationalDisclaimer}\n\n'
                            '• You control all data entered into StandUpa and may edit or delete it at any time.\n'
                            '• StandUpa never transmits records to schools, servers, or external parties automatically.',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.dangerRed,
                  side: BorderSide(
                    color: AppTheme.dangerRed.withValues(alpha: 0.5),
                  ),
                ),
                onPressed: () async {
                  await appState.logout();
                  if (context.mounted) {
                    Navigator.of(context).popUntil((r) => r.isFirst);
                  }
                },
                icon: const Icon(Icons.logout_rounded),
                label: const Text('Log Out'),
              ),
            ],
          );
        },
      ),
    );
  }
}
