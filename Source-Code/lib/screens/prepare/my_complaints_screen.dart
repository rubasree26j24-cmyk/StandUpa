import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/storage/complaint_service.dart';
import '../../models/complaint_record.dart';

class MyComplaintsScreen extends StatelessWidget {
  const MyComplaintsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final student = FirebaseAuth.instance.currentUser;
    return Scaffold(
      appBar: AppBar(title: const Text('My Complaints')),
      body: student == null
          ? const Center(
              child: Text('Submit a complaint first to create your secure ID.'),
            )
          : StreamBuilder<List<ComplaintRecord>>(
              stream: ComplaintService().watchStudentComplaints(student.uid),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(
                    child: Text('Could not load complaints: ${snapshot.error}'),
                  );
                }
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final complaints = snapshot.data!;
                if (complaints.isEmpty) {
                  return const Center(
                    child: Text('You have not submitted any complaints yet.'),
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: complaints.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final complaint = complaints[index];
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.report_rounded),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    complaint.title,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(fontWeight: FontWeight.w700),
                                  ),
                                ),
                                Chip(label: Text(complaint.status.label)),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text('Advisor: ${complaint.advisorName}'),
                            const SizedBox(height: 8),
                            Text(complaint.description),
                            const SizedBox(height: 12),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Theme.of(context)
                                    .colorScheme
                                    .surfaceContainerHighest
                                    .withValues(alpha: 0.45),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                complaint.advisorReply.isEmpty
                                    ? 'Your advisor has not replied yet.'
                                    : 'Advisor reply\n${complaint.advisorReply}',
                                style: TextStyle(
                                  fontWeight: complaint.advisorReply.isEmpty
                                      ? FontWeight.normal
                                      : FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
