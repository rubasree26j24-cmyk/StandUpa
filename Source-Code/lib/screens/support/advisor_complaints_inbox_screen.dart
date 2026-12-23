import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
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
    final email = _emailCtrl.text.trim();
    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter the advisor email first.')),
      );
      return;
    }
    if (_passwordCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter the advisor password.')),
      );
      return;
    }
    setState(() => _signingIn = true);
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: _passwordCtrl.text,
      );
      if (mounted) setState(() {});
    } on FirebaseAuthException catch (error) {
      if (mounted) {
        final message = switch (error.code) {
          'invalid-credential' => 'Email or password is incorrect. If this advisor has not been created yet, tap Create Advisor Account.',
          'invalid-email' => 'Enter a valid advisor email address.',
          'too-many-requests' =>
            'Too many sign-in attempts. Wait briefly and try again.',
          _ => 'Advisor sign-in failed: ${error.message ?? error.code}',
        };
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(message)));
      }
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
    final email = _emailCtrl.text.trim();
    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter an advisor email first.')),
      );
      return;
    }
    if (_passwordCtrl.text.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Advisor password must be at least 6 characters.'),
        ),
      );
      return;
    }
    setState(() => _creatingAccount = true);
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: _passwordCtrl.text,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Advisor account created. Complaint Inbox opened.'),
          ),
        );
        setState(() {});
      }
    } on FirebaseAuthException catch (error) {
      if (mounted) {
        final message = switch (error.code) {
          'email-already-in-use' => 'This email is already an advisor account. Enter the password and tap Sign In.',
          'invalid-email' => 'Enter a valid advisor email address.',
          'weak-password' =>
            'Use a stronger password with at least 6 characters.',
          'operation-not-allowed' =>
            'Email/password sign-in is not enabled in Firebase Authentication.',
          _ =>
            'Advisor account creation failed: ${error.message ?? error.code}',
        };
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(message)));
      }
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

  Future<void> _replyToComplaint(
    ComplaintRecord complaint,
    ComplaintService service,
  ) async {
    final replyController = TextEditingController(text: complaint.advisorReply);
    final reply = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Reply to Student'),
        content: TextField(
          controller: replyController,
          autofocus: true,
          minLines: 3,
          maxLines: 6,
          decoration: const InputDecoration(
            labelText: 'Advisor reply',
            hintText: 'Write a supportive response or next steps.',
            alignLabelWithHint: true,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.of(dialogContext).pop(replyController.text.trim()),
            child: const Text('Send Reply'),
          ),
        ],
      ),
    );
    replyController.dispose();
    if (reply == null || reply.isEmpty) return;

    try {
      await service.replyToComplaint(complaintId: complaint.id, reply: reply);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Reply sent to the student.')),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Could not send reply: $error')));
      }
    }
  }

  Future<void> _deleteComplaint(ComplaintRecord complaint) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Complaint?'),
        content: const Text(
          'This permanently deletes the complaint and its reply. This cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (shouldDelete != true) return;

    try {
      await ComplaintService().deleteComplaint(complaint.id);
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('Complaint deleted.')));
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not delete complaint: $error')),
        );
      }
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
          IconButton(
            tooltip: 'Copy Advisor UID',
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: firebaseUser.uid));
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Advisor UID copied.')),
                );
              }
            },
            icon: const Icon(Icons.copy_rounded),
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
                          if (complaint.advisorReply.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            Text(
                              'Previous reply: ${complaint.advisorReply}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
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
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 10,
                            runSpacing: 8,
                            children: [
                              FilledButton.icon(
                                onPressed: () =>
                                    _replyToComplaint(complaint, service),
                                icon: const Icon(Icons.reply_rounded),
                                label: Text(
                                  complaint.advisorReply.isEmpty
                                      ? 'Reply to Student'
                                      : 'Edit Reply',
                                ),
                              ),
                              OutlinedButton.icon(
                                onPressed: () => _deleteComplaint(complaint),
                                icon: const Icon(Icons.delete_outline_rounded),
                                label: const Text('Delete Complaint'),
                              ),
                            ],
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
