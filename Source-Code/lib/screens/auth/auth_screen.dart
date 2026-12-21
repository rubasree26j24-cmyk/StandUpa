import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/validators.dart';
import '../../providers/app_state.dart';
import '../../widgets/disclaimer_banner.dart';
import '../../widgets/standupa_logo.dart';

class AuthScreen extends StatefulWidget {
  final AppState appState;

  const AuthScreen({super.key, required this.appState});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _usernameCtrl = TextEditingController();
  final _passcodeCtrl = TextEditingController();
  final _schoolNoteCtrl = TextEditingController();

  bool _isRegister = false;
  bool _obscurePasscode = true;
  bool _submitting = false;
  String _selectedRole = AppConstants.userRoles.first;
  String? _errorText;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _usernameCtrl.dispose();
    _passcodeCtrl.dispose();
    _schoolNoteCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _submitting = true;
      _errorText = null;
    });

    String? error;
    if (_isRegister) {
      error = await widget.appState.register(
        displayName: _nameCtrl.text,
        username: _usernameCtrl.text,
        role: _selectedRole,
        passcode: _passcodeCtrl.text,
        gradeOrSchoolNote: _schoolNoteCtrl.text,
      );
    } else {
      error = await widget.appState.login(
        username: _usernameCtrl.text,
        passcode: _passcodeCtrl.text,
      );
    }

    if (mounted) {
      setState(() {
        _submitting = false;
        _errorText = error;
      });
    }
  }

  Future<void> _guestAccess() async {
    setState(() => _submitting = true);
    await widget.appState.continueAsGuest();
    if (mounted) setState(() => _submitting = false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 8),
              const Center(child: StandUpaLogo(size: 72)),
              const SizedBox(height: 16),
              Text(
                _isRegister ? 'Create Your StandUpa Profile' : 'Welcome Back',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Private, offline-first school bullying reporting preparation.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.72),
                ),
              ),
              const SizedBox(height: 20),
              SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(
                    value: false,
                    label: Text('Sign In'),
                    icon: Icon(Icons.login_rounded),
                  ),
                  ButtonSegment(
                    value: true,
                    label: Text('Create Account'),
                    icon: Icon(Icons.person_add_alt_1_rounded),
                  ),
                ],
                selected: {_isRegister},
                onSelectionChanged: (val) {
                  setState(() {
                    _isRegister = val.first;
                    _errorText = null;
                  });
                },
              ),
              const SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        if (_isRegister) ...[
                          TextFormField(
                            controller: _nameCtrl,
                            textInputAction: TextInputAction.next,
                            validator: (v) =>
                                Validators.minLength(v, 2, label: 'Name'),
                            decoration: const InputDecoration(
                              labelText: 'Your Name / Nickname',
                              prefixIcon: Icon(Icons.badge_outlined),
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                        TextFormField(
                          controller: _usernameCtrl,
                          textInputAction: TextInputAction.next,
                          validator: Validators.emailOrUsername,
                          decoration: const InputDecoration(
                            labelText: 'Username or Email',
                            prefixIcon: Icon(Icons.person_outline_rounded),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _passcodeCtrl,
                          obscureText: _obscurePasscode,
                          validator: (v) =>
                              Validators.minLength(v, 4, label: 'Passcode'),
                          decoration: InputDecoration(
                            labelText: 'Passcode (min 4 characters)',
                            prefixIcon: const Icon(Icons.lock_outline_rounded),
                            suffixIcon: IconButton(
                              onPressed: () => setState(
                                () => _obscurePasscode = !_obscurePasscode,
                              ),
                              icon: Icon(
                                _obscurePasscode
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                              ),
                            ),
                          ),
                        ),
                        if (_isRegister) ...[
                          const SizedBox(height: 12),
                          DropdownButtonFormField<String>(
                            initialValue: _selectedRole,
                            decoration: const InputDecoration(
                              labelText: 'I am using StandUpa as a',
                              prefixIcon: Icon(Icons.school_outlined),
                            ),
                            items: AppConstants.userRoles
                                .map(
                                  (r) => DropdownMenuItem(
                                    value: r,
                                    child: Text(r),
                                  ),
                                )
                                .toList(),
                            onChanged: (val) {
                              if (val != null) {
                                setState(() => _selectedRole = val);
                              }
                            },
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _schoolNoteCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Class / Grade (Optional)',
                              prefixIcon: Icon(Icons.class_outlined),
                            ),
                          ),
                        ],
                        if (_errorText != null) ...[
                          const SizedBox(height: 12),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppTheme.dangerRed.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              _errorText!,
                              style: const TextStyle(
                                color: AppTheme.dangerRed,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 18),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton(
                            onPressed: _submitting ? null : _submit,
                            child: _submitting
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : Text(
                                    _isRegister
                                        ? 'Create Local Account'
                                        : 'Sign In',
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              OutlinedButton.icon(
                onPressed: _submitting ? null : _guestAccess,
                icon: const Icon(Icons.explore_outlined),
                label: const Text('Continue as Guest (No Sign-Up Needed)'),
              ),
              const SizedBox(height: 18),
              const DisclaimerBanner(
                title: 'Privacy Promise',
                message: AppConstants.privacyNotice,
                icon: Icons.shield_outlined,
                accentColor: AppTheme.primaryPurple,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
