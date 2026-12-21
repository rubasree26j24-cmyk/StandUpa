class UserProfile {
  final String id;
  final String displayName;
  final String username;
  final String role;
  final String gradeOrSchoolNote;
  final String classAdvisorName;
  final String classAdvisorContact;
  final String classAdvisorUid;
  final String classAdvisorEmail;
  final bool isGuest;
  final String passcodeHash;
  final bool pinLockEnabled;
  final String pinHash;
  final bool remindersEnabled;
  final String themePreference; // 'light', 'dark', 'system'

  const UserProfile({
    required this.id,
    required this.displayName,
    required this.username,
    required this.role,
    this.gradeOrSchoolNote = '',
    this.classAdvisorName = '',
    this.classAdvisorContact = '',
    this.classAdvisorUid = '',
    this.classAdvisorEmail = '',
    this.isGuest = false,
    this.passcodeHash = '',
    this.pinLockEnabled = false,
    this.pinHash = '',
    this.remindersEnabled = true,
    this.themePreference = 'light',
  });

  factory UserProfile.guest() => const UserProfile(
    id: 'guest',
    displayName: 'Guest Student',
    username: 'guest',
    role: 'Student',
    isGuest: true,
  );

  UserProfile copyWith({
    String? id,
    String? displayName,
    String? username,
    String? role,
    String? gradeOrSchoolNote,
    String? classAdvisorName,
    String? classAdvisorContact,
    String? classAdvisorUid,
    String? classAdvisorEmail,
    bool? isGuest,
    String? passcodeHash,
    bool? pinLockEnabled,
    String? pinHash,
    bool? remindersEnabled,
    String? themePreference,
  }) {
    return UserProfile(
      id: id ?? this.id,
      displayName: displayName ?? this.displayName,
      username: username ?? this.username,
      role: role ?? this.role,
      gradeOrSchoolNote: gradeOrSchoolNote ?? this.gradeOrSchoolNote,
      classAdvisorName: classAdvisorName ?? this.classAdvisorName,
      classAdvisorContact: classAdvisorContact ?? this.classAdvisorContact,
      classAdvisorUid: classAdvisorUid ?? this.classAdvisorUid,
      classAdvisorEmail: classAdvisorEmail ?? this.classAdvisorEmail,
      isGuest: isGuest ?? this.isGuest,
      passcodeHash: passcodeHash ?? this.passcodeHash,
      pinLockEnabled: pinLockEnabled ?? this.pinLockEnabled,
      pinHash: pinHash ?? this.pinHash,
      remindersEnabled: remindersEnabled ?? this.remindersEnabled,
      themePreference: themePreference ?? this.themePreference,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'displayName': displayName,
    'username': username,
    'role': role,
    'gradeOrSchoolNote': gradeOrSchoolNote,
    'classAdvisorName': classAdvisorName,
    'classAdvisorContact': classAdvisorContact,
    'classAdvisorUid': classAdvisorUid,
    'classAdvisorEmail': classAdvisorEmail,
    'isGuest': isGuest,
    'passcodeHash': passcodeHash,
    'pinLockEnabled': pinLockEnabled,
    'pinHash': pinHash,
    'remindersEnabled': remindersEnabled,
    'themePreference': themePreference,
  };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
    id: json['id'] as String? ?? 'guest',
    displayName: json['displayName'] as String? ?? 'Student',
    username: json['username'] as String? ?? 'student',
    role: json['role'] as String? ?? 'Student',
    gradeOrSchoolNote: json['gradeOrSchoolNote'] as String? ?? '',
    classAdvisorName: json['classAdvisorName'] as String? ?? '',
    classAdvisorContact: json['classAdvisorContact'] as String? ?? '',
    classAdvisorUid: json['classAdvisorUid'] as String? ?? '',
    classAdvisorEmail: json['classAdvisorEmail'] as String? ?? '',
    isGuest: json['isGuest'] as bool? ?? false,
    passcodeHash: json['passcodeHash'] as String? ?? '',
    pinLockEnabled: json['pinLockEnabled'] as bool? ?? false,
    pinHash: json['pinHash'] as String? ?? '',
    remindersEnabled: json['remindersEnabled'] as bool? ?? true,
    themePreference: json['themePreference'] as String? ?? 'light',
  );
}
