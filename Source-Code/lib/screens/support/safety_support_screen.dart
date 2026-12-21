import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/link_helper.dart';
import '../../data/safety_support_data.dart';

class SafetySupportScreen extends StatelessWidget {
  const SafetySupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Safety & Support')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.dangerRed.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: AppTheme.dangerRed.withValues(alpha: 0.35),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(
                      Icons.warning_amber_rounded,
                      color: AppTheme.dangerRed,
                      size: 26,
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'If You Are in Immediate Danger',
                        style: TextStyle(
                          color: AppTheme.dangerRed,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '1. Move immediately to a safe, busy place near a teacher, staff member, or trusted adult.\n'
                  '2. Do not stay isolated or try to confront an aggressive group alone.\n'
                  '3. Call 112 (Emergency) or 1098 (Childline India) right away or ask an adult to call for you.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.45,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppTheme.dangerRed,
                        ),
                        onPressed: () => LinkHelper.dialNumber(context, '112'),
                        icon: const Icon(Icons.call_rounded, size: 18),
                        label: const Text('Call 112'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppTheme.primaryBlue,
                        ),
                        onPressed: () => LinkHelper.dialNumber(context, '1098'),
                        icon: const Icon(Icons.support_agent_rounded, size: 18),
                        label: const Text('Call 1098'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Official Emergency & Child Protection Helplines (India)',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          ...emergencyHelplines.map(
            (c) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  leading: CircleAvatar(
                    backgroundColor: AppTheme.primaryBlue.withValues(
                      alpha: 0.12,
                    ),
                    child: Icon(c.icon, color: AppTheme.primaryBlue),
                  ),
                  title: Text(
                    '${c.name} (${c.number})',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text('${c.description}\n${c.availability}'),
                  ),
                  isThreeLine: true,
                  trailing: IconButton.filledTonal(
                    tooltip: 'Call ${c.number}',
                    onPressed: () => LinkHelper.dialNumber(context, c.number),
                    icon: const Icon(Icons.phone_rounded),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          _BulletSection(
            title: 'Personal Safety Recommendations',
            icon: Icons.health_and_safety_rounded,
            color: AppTheme.primaryBlue,
            items: personalSafetyTips,
          ),
          const SizedBox(height: 12),
          _BulletSection(
            title: 'Trusted Adult, Parent & Teacher Support',
            icon: Icons.family_restroom_rounded,
            color: AppTheme.primaryPurple,
            items: trustedAdultSteps,
          ),
          const SizedBox(height: 12),
          _BulletSection(
            title: 'School Reporting Channels',
            icon: Icons.account_balance_rounded,
            color: AppTheme.softSky,
            items: schoolReportingChannels,
          ),
        ],
      ),
    );
  }
}

class _BulletSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final List<String> items;

  const _BulletSection({
    required this.title,
    required this.icon,
    required this.color,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ...items.map(
              (line) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  '• $line',
                  style: theme.textTheme.bodySmall?.copyWith(height: 1.45),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
