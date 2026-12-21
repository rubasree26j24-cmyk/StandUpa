import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/storage/complaint_service.dart';
import '../../models/complaint_record.dart';

class AdvisorComplaintsInboxScreen extends StatefulWidget {
  const AdvisorComplaintsInboxScreen({super.key});

  @override
  State<AdvisorComplaintsInboxScreen> createState() =>
      _AdvisorComplaintsInboxScreenState();
}

class _AdvisorComplaintsInboxScreenState
    extends State<AdvisorComplaintsInboxScreen> {
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _signingIn = false;
  bool _creatingAccount = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    if (_emailCtrl.text.trim().isEmpty || _passwordCtrl.text.isEmpty) return;
    setState(() => _signingIn = true);
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailCtrl.text.trim(),
        password: _passwordCtrl.text,
      );
      if (mounted) setState(() {});
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Advisor sign-in failed: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _signingIn = false);
    }
  }

  Future<void> _createAccount() async {
    if (_emailCtrl.text.trim().isEmpty || _passwordCtrl.text.length < 6) return;
    setState(() => _creatingAccount = true);
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _emailCtrl.text.trim(),
        password: _passwordCtrl.text,
      );
      if (mounted) setState(() {});
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Advisor account creation failed: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _creatingAccount = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final firebaseUser = FirebaseAuth.instance.currentUser;
    if (firebaseUser == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Complaint Inbox')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Class Advisor Sign In',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 10),
            const Text(
              'Sign in with the Firebase advisor account assigned to your school.',
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _emailCtrl,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'Advisor Email'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _passwordCtrl,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Password'),
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: _signingIn ? null : _signIn,
              icon: const Icon(Icons.login_rounded),
              label: Text(_signingIn ? 'Signing in...' : 'Sign In'),
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: _creatingAccount ? null : _createAccount,
              icon: const Icon(Icons.person_add_rounded),
              label: Text(
                _creatingAccount ? 'Creating...' : 'Create Advisor Account',
              ),
            ),
          ],
        ),
      );
    }

    final service = ComplaintService();
    return Scaffold(
      appBar: AppBar(
        title: Text('Complaint Inbox • ${firebaseUser.uid.substring(0, 8)}'),
        actions: [
          IconButton(
            tooltip: 'Sign out',
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (mounted) setState(() {});
            },
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: StreamBuilder<List<ComplaintRecord>>(
        stream: service.watchAdvisorComplaints(firebaseUser.uid),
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
            return const Center(child: Text('No complaints submitted yet.'));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: complaints.length,
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final complaint = complaints[index];
              return Card(
                child: ExpansionTile(
                  leading: const Icon(Icons.report_rounded),
                  title: Text(complaint.title),
                  subtitle: Text(
                    '${complaint.studentName} • ${complaint.studentClass.isEmpty ? 'Class not set' : complaint.studentClass}\n${complaint.status.label}',
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Location: ${complaint.location}'),
                          const SizedBox(height: 8),
                          Text(complaint.description),
                          if (complaint.witnesses.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            Text('Witnesses: ${complaint.witnesses}'),
                          ],
                          if (complaint.evidenceRefs.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            Text('Evidence: ${complaint.evidenceRefs}'),
                          ],
                          const SizedBox(height: 12),
                          DropdownButtonFormField<ComplaintStatus>(
                            initialValue: complaint.status,
                            decoration: const InputDecoration(
                              labelText: 'Complaint Status',
                            ),
                            items: ComplaintStatus.values
                                .map(
                                  (status) => DropdownMenuItem(
                                    value: status,
                                    child: Text(status.label),
                                  ),
                                )
                                .toList(),
                            onChanged: (status) async {
                              if (status == null) return;
                              await service.updateStatus(
                                complaintId: complaint.id,
                                status: status,
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
