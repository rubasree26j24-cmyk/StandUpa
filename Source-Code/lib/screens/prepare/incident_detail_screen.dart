import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_theme.dart';
import '../../models/incident_record.dart';
import '../../providers/app_state.dart';
import 'incident_form_screen.dart';

class IncidentDetailScreen extends StatelessWidget {
  final AppState appState;
  final String incidentId;

  const IncidentDetailScreen({
    super.key,
    required this.appState,
    required this.incidentId,
  });

  Future<void> _confirmDelete(BuildContext context, IncidentRecord record) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Incident Record?'),
        content: Text(
          'This will permanently remove "${record.title}" from this device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppTheme.dangerRed),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirm == true) {
      await appState.deleteIncident(record.id);
      if (context.mounted) {
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final match =
            appState.incidents.where((e) => e.id == incidentId).toList();
        if (match.isEmpty) {
          return Scaffold(
            appBar: AppBar(title: const Text('Incident Record')),
            body: const Center(child: Text('Record no longer exists.')),
          );
        }
        final record = match.first;
        final formattedDate =
            DateFormat('dd MMM yyyy • hh:mm a').format(record.dateTime);

        return Scaffold(
          appBar: AppBar(
            title: const Text('Incident Summary'),
            actions: [
              IconButton(
                tooltip: 'Edit',
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => IncidentFormScreen(
                      appState: appState,
                      existing: record,
                    ),
                  ),
                ),
                icon: const Icon(Icons.edit_rounded),
              ),
              IconButton(
                tooltip: 'Delete',
                onPressed: () => _confirmDelete(context, record),
                icon: const Icon(Icons.delete_outline_rounded),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: record.type.color.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          record.type.label,
                          style: TextStyle(
                            color: record.type.color,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        record.title,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _MetaRow(
                        icon: Icons.event_rounded,
                        text: formattedDate,
                      ),
                      const SizedBox(height: 4),
                      _MetaRow(
                        icon: Icons.location_on_outlined,
                        text: record.location,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _DetailBlock(
                title: 'What Happened',
                body: record.description,
              ),
              if (record.witnesses.isNotEmpty) ...[
                const SizedBox(height: 12),
                _DetailBlock(
                  title: 'Witnesses',
                  body: record.witnesses,
                ),
              ],
              if (record.evidenceRefs.isNotEmpty) ...[
                const SizedBox(height: 12),
                _DetailBlock(
                  title: 'Evidence References',
                  body: record.evidenceRefs,
                ),
              ],
              if (record.notes.isNotEmpty) ...[
                const SizedBox(height: 12),
                _DetailBlock(
                  title: 'Additional Notes',
                  body: record.notes,
                ),
              ],
              const SizedBox(height: 18),
              FilledButton.icon(
                onPressed: () async {
                  await Clipboard.setData(
                    ClipboardData(text: record.toFormattedSummary()),
                  );
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Formatted incident summary copied to clipboard.',
                        ),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  }
                },
                icon: const Icon(Icons.copy_all_rounded),
                label: const Text('Copy Summary to Share with Trusted Adult'),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MetaRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _MetaRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(
          icon,
          size: 16,
          color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
            ),
          ),
        ),
      ],
    );
  }
}

class _DetailBlock extends StatelessWidget {
  final String title;
  final String body;

  const _DetailBlock({required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppTheme.primaryBlue,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              body,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
            ),
          ],
        ),
      ),
    );
  }
}
