import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../../core/constants/app_constants.dart';
import '../../models/incident_record.dart';
import '../../providers/app_state.dart';
import '../../widgets/disclaimer_banner.dart';
import '../../widgets/empty_state_widget.dart';
import '../../widgets/pin_lock_dialog.dart';
import 'incident_detail_screen.dart';
import 'incident_form_screen.dart';

class IncidentListScreen extends StatelessWidget {
  final AppState appState;

  const IncidentListScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Incident Documentation')),
      floatingActionButton: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          final locked =
              (appState.currentUser?.pinLockEnabled ?? false) &&
              !appState.isSessionUnlocked;
          if (locked) return const SizedBox.shrink();
          return FloatingActionButton.extended(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => IncidentFormScreen(appState: appState),
              ),
            ),
            icon: const Icon(Icons.add_rounded),
            label: const Text('New Record'),
          );
        },
      ),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          return PrivacyLockGate(
            appState: appState,
            sectionTitle: 'Incident Records',
            child: appState.incidents.isEmpty
                ? ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      const DisclaimerBanner(
                        title: 'Private Local Storage Only',
                        message: AppConstants.privacyNotice,
                        icon: Icons.lock_outline_rounded,
                      ),
                      const SizedBox(height: 24),
                      EmptyStateWidget(
                        icon: Icons.note_alt_outlined,
                        title: 'No Incident Records Yet',
                        message: 'Keep a private timeline of what happened, dates, locations, witnesses, and saved evidence. Nothing is shared without your explicit action.',
                        actionLabel: 'Add First Record',
                        onAction: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) =>
                                IncidentFormScreen(appState: appState),
                          ),
                        ),
                      ),
                    ],
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 92),
                    itemCount: appState.incidents.length + 1,
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return const Padding(
                          padding: EdgeInsets.only(bottom: 12),
                          child: DisclaimerBanner(
                            title: 'Private Local Records',
                            message: 'Tap any record to view, edit, delete, or copy a summary for a trusted adult.',
                            icon: Icons.verified_user_outlined,
                          ),
                        );
                      }
                      final rec = appState.incidents[index - 1];
                      final dateStr = DateFormat('dd MMM yyyy • hh:mm a')
                          .format(rec.dateTime);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Card(
                          child: InkWell(
                            borderRadius: BorderRadius.circular(18),
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => IncidentDetailScreen(
                                  appState: appState,
                                  incidentId: rec.id,
                                ),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 44,
                                    height: 44,
                                    decoration: BoxDecoration(
                                      color: rec.type.color.withValues(
                                        alpha: 0.12,
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      rec.type.icon,
                                      color: rec.type.color,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          rec.title,
                                          style: theme.textTheme.titleMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.w700,
                                              ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          '$dateStr • ${rec.location}',
                                          style: theme.textTheme.bodySmall
                                              ?.copyWith(
                                                color: theme
                                                    .colorScheme
                                                    .onSurface
                                                    .withValues(alpha: 0.7),
                                              ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          rec.description,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: theme.textTheme.bodySmall,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Icon(Icons.chevron_right_rounded),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          );
        },
      ),
    );
  }
}
