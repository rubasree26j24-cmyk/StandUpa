import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/validators.dart';
import '../../data/bullying_types_data.dart';
import '../../data/help_resources_data.dart';
import '../../data/rights_and_laws_data.dart';
import '../../models/personal_note.dart';
import '../../providers/app_state.dart';
import '../../widgets/empty_state_widget.dart';
import '../../widgets/pin_lock_dialog.dart';
import '../prepare/checklist_screen.dart';
import '../prepare/incident_detail_screen.dart';
import '../prepare/incident_list_screen.dart';
import 'profile_settings_screen.dart';

class PersonalReferenceScreen extends StatelessWidget {
  final AppState appState;

  const PersonalReferenceScreen({super.key, required this.appState});

  Future<void> _openNoteDialog(
    BuildContext context, {
    PersonalNote? existing,
  }) async {
    final formKey = GlobalKey<FormState>();
    final titleCtrl = TextEditingController(text: existing?.title ?? '');
    final contentCtrl = TextEditingController(text: existing?.content ?? '');
    String category = existing?.category ?? 'Trusted Adults';
    const categories = [
      'Trusted Adults',
      'Rights & Laws',
      'Meeting Prep',
      'General',
    ];

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: Text(existing == null ? 'New Personal Note' : 'Edit Note'),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: titleCtrl,
                    validator: (v) =>
                        Validators.requiredField(v, label: 'Title'),
                    decoration: const InputDecoration(labelText: 'Title *'),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: category,
                    decoration: const InputDecoration(labelText: 'Category'),
                    items: categories
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setLocal(() => category = v);
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: contentCtrl,
                    maxLines: 4,
                    validator: (v) =>
                        Validators.requiredField(v, label: 'Note content'),
                    decoration: const InputDecoration(
                      labelText: 'Private Note *',
                      alignLabelWithHint: true,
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
      final now = DateTime.now();
      await appState.addOrUpdateNote(
        PersonalNote(
          id: existing?.id ?? 'note_${now.microsecondsSinceEpoch}',
          title: titleCtrl.text.trim(),
          category: category,
          content: contentCtrl.text.trim(),
          updatedAt: now,
        ),
      );
    }

    titleCtrl.dispose();
    contentCtrl.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Personal Reference'),
        actions: [
          ListenableBuilder(
            listenable: appState,
            builder: (context, _) {
              final pinEnabled = appState.currentUser?.pinLockEnabled ?? false;
              if (!pinEnabled || !appState.isSessionUnlocked) {
                return const SizedBox.shrink();
              }
              return IconButton(
                tooltip: 'Lock Personal Space',
                onPressed: appState.lockPersonalSpace,
                icon: const Icon(Icons.lock_outline_rounded),
              );
            },
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          return PrivacyLockGate(
            appState: appState,
            sectionTitle: 'My Personal Reference',
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (!(appState.currentUser?.pinLockEnabled ?? false))
                  Card(
                    child: ListTile(
                      leading: const Icon(
                        Icons.shield_outlined,
                        color: AppTheme.primaryPurple,
                      ),
                      title: const Text(
                        'Protect Sensitive Notes with a PIN',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: const Text(
                        'Enable a 4-digit Privacy PIN in Settings so others using your phone cannot view your notes.',
                      ),
                      trailing: TextButton(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) =>
                                ProfileSettingsScreen(appState: appState),
                          ),
                        ),
                        child: const Text('Set PIN'),
                      ),
                    ),
                  ),
                const SizedBox(height: 12),
                _SectionHeader(
                  title: 'Personal Notes (${appState.notes.length})',
                  actionLabel: 'Add Note',
                  onAction: () => _openNoteDialog(context),
                ),
                const SizedBox(height: 8),
                if (appState.notes.isEmpty)
                  Card(
                    child: EmptyStateWidget(
                      icon: Icons.sticky_note_2_outlined,
                      title: 'No Personal Notes Yet',
                      message: 'Store trusted adult contact details, questions for your counselor, or personal reminders privately.',
                      actionLabel: 'Create Note',
                      onAction: () => _openNoteDialog(context),
                    ),
                  )
                else
                  ...appState.notes.map(
                    (note) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Card(
                        child: ListTile(
                          title: Text(
                            note.title,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              '${note.category} • ${DateFormat('dd MMM').format(note.updatedAt)}\n${note.content}',
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          isThreeLine: true,
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                tooltip: 'Edit note',
                                onPressed: () =>
                                    _openNoteDialog(context, existing: note),
                                icon: const Icon(Icons.edit_outlined, size: 20),
                              ),
                              IconButton(
                                tooltip: 'Delete note',
                                onPressed: () => appState.deleteNote(note.id),
                                icon: const Icon(
                                  Icons.delete_outline_rounded,
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 16),
                _SectionHeader(
                  title:
                      'Saved Incident Records (${appState.incidents.length})',
                  actionLabel: 'Manage All',
                  onAction: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => IncidentListScreen(appState: appState),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                if (appState.incidents.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        'No incident records saved yet. Use Incident Documentation when you need to log an event.',
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                  )
                else
                  ...appState.incidents
                      .take(3)
                      .map(
                        (rec) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Card(
                            child: ListTile(
                              leading: const Icon(
                                Icons.description_outlined,
                                color: AppTheme.primaryBlue,
                              ),
                              title: Text(
                                rec.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              subtitle: Text(
                                '${DateFormat('dd MMM yyyy').format(rec.dateTime)} • ${rec.location}',
                              ),
                              trailing: const Icon(Icons.chevron_right_rounded),
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => IncidentDetailScreen(
                                    appState: appState,
                                    incidentId: rec.id,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                const SizedBox(height: 16),
                _SectionHeader(title: 'Saved Legal & Awareness Bookmarks'),
                const SizedBox(height: 8),
                ..._buildBookmarksList(context, theme),
                const SizedBox(height: 16),
                _SectionHeader(
                  title: 'Preparation & Activity Progress',
                  actionLabel: 'Open Checklist',
                  onAction: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => ChecklistScreen(appState: appState),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        _ActivityRow(
                          label: 'Preparation Checklist Completed',
                          value:
                              '${appState.completedChecklistCount} / ${appState.checklistItems.length}',
                        ),
                        const Divider(height: 20),
                        _ActivityRow(
                          label: 'Bullying Types Explored',
                          value:
                              '${appState.completedAwarenessIds.length} / ${bullyingCategories.length}',
                        ),
                        const Divider(height: 20),
                        _ActivityRow(
                          label: 'Real-Life Scenarios Reviewed',
                          value: '${appState.completedScenarioIds.length} / 4',
                        ),
                        const Divider(height: 20),
                        _ActivityRow(
                          label: 'Latest Awareness Quiz Score',
                          value: appState.lastQuizScore == null
                              ? 'Not attempted yet'
                              : '${appState.lastQuizScore} / 6',
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  List<Widget> _buildBookmarksList(BuildContext context, ThemeData theme) {
    final ids = appState.bookmarkedIds;
    if (ids.isEmpty) {
      return [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Tap the bookmark icon on any item in Know Your Rights, Bullying Awareness, or Articles to pin it here for quick reference.',
              style: theme.textTheme.bodySmall,
            ),
          ),
        ),
      ];
    }

    final items = <Widget>[];
    for (final id in ids) {
      String? title;
      String? subtitle;

      final legal = legalReferences.where((e) => e.id == id);
      if (legal.isNotEmpty) {
        title = legal.first.title;
        subtitle = legal.first.officialReference;
      } else if (id.startsWith('bully_')) {
        final key = id.replaceFirst('bully_', '');
        final cat = bullyingCategories.where((e) => e.id == key);
        if (cat.isNotEmpty) {
          title = cat.first.title;
          subtitle = cat.first.shortSummary;
        }
      } else {
        final art = helpArticles.where((e) => e.id == id);
        if (art.isNotEmpty) {
          title = art.first.title;
          subtitle = art.first.readTime;
        }
      }

      if (title != null) {
        items.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Card(
              child: ListTile(
                leading: const Icon(
                  Icons.bookmark_rounded,
                  color: AppTheme.primaryPurple,
                ),
                title: Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: subtitle != null ? Text(subtitle) : null,
                trailing: IconButton(
                  tooltip: 'Remove bookmark',
                  onPressed: () => appState.toggleBookmark(id),
                  icon: const Icon(Icons.close_rounded, size: 20),
                ),
              ),
            ),
          ),
        );
      }
    }
    return items;
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  const _SectionHeader({required this.title, this.actionLabel, this.onAction});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        if (actionLabel != null && onAction != null)
          TextButton(onPressed: onAction, child: Text(actionLabel!)),
      ],
    );
  }
}

class _ActivityRow extends StatelessWidget {
  final String label;
  final String value;

  const _ActivityRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: Text(label)),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            color: AppTheme.primaryBlue,
          ),
        ),
      ],
    );
  }
}
