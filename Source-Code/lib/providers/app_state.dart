import 'package:material_ui/material_ui.dart';

import '../../data/reporting_guide_data.dart';
import '../../models/checklist_item.dart';
import '../../models/incident_record.dart';
import '../../models/personal_note.dart';
import '../../models/user_profile.dart';
import '../core/storage/local_storage_service.dart';

class AppState extends ChangeNotifier {
  final LocalStorageService _storage;

  AppState({LocalStorageService? storage})
    : _storage = storage ?? LocalStorageService();

  bool _isInitialized = false;
  bool _isLoading = false;
  bool _onboardingSeen = false;
  bool _isSessionUnlocked = true;

  UserProfile? _currentUser;
  List<IncidentRecord> _incidents = [];
  Map<String, bool> _checklistStatus = {};
  List<PersonalNote> _notes = [];
  Set<String> _bookmarkedIds = {};
  Set<String> _completedScenarioIds = {};
  Set<String> _completedAwarenessIds = {};
  int? _lastQuizScore;

  bool get isInitialized => _isInitialized;
  bool get isLoading => _isLoading;
  bool get onboardingSeen => _onboardingSeen;
  bool get isLoggedIn => _currentUser != null;
  bool get isSessionUnlocked => _isSessionUnlocked;

  UserProfile? get currentUser => _currentUser;
  List<IncidentRecord> get incidents => List.unmodifiable(_incidents);
  List<PersonalNote> get notes => List.unmodifiable(_notes);
  Set<String> get bookmarkedIds => Set.unmodifiable(_bookmarkedIds);
  Set<String> get completedScenarioIds =>
      Set.unmodifiable(_completedScenarioIds);
  Set<String> get completedAwarenessIds =>
      Set.unmodifiable(_completedAwarenessIds);
  int? get lastQuizScore => _lastQuizScore;

  ThemeMode get themeMode {
    switch (_currentUser?.themePreference) {
      case 'dark':
        return ThemeMode.dark;
      case 'system':
        return ThemeMode.system;
      default:
        return ThemeMode.light;
    }
  }

  List<ChecklistItem> get checklistItems {
    return defaultChecklistItems
        .map(
          (item) =>
              item.copyWith(isCompleted: _checklistStatus[item.id] ?? false),
        )
        .toList();
  }

  int get completedChecklistCount =>
      checklistItems.where((e) => e.isCompleted).length;

  double get checklistProgress => defaultChecklistItems.isEmpty
      ? 0
      : completedChecklistCount / defaultChecklistItems.length;

  double get overallPreparationProgress {
    final awarenessPart =
        (_completedAwarenessIds.length.clamp(0, 5)) / 5.0 * 0.25;
    final checklistPart = checklistProgress * 0.40;
    final scenarioPart =
        (_completedScenarioIds.length.clamp(0, 4)) / 4.0 * 0.20;
    final docPart = (_incidents.isNotEmpty ? 1.0 : 0.0) * 0.15;
    return (awarenessPart + checklistPart + scenarioPart + docPart).clamp(
      0.0,
      1.0,
    );
  }

  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    _onboardingSeen = await _storage.hasSeenOnboarding();
    _currentUser = await _storage.getActiveUser();
    if (_currentUser != null) {
      await _loadUserScopedData(_currentUser!.id);
      _isSessionUnlocked = !_currentUser!.pinLockEnabled;
    }

    _isInitialized = true;
    _isLoading = false;
    notifyListeners();
  }

  Future<void> completeOnboarding() async {
    _onboardingSeen = true;
    await _storage.setOnboardingSeen();
    notifyListeners();
  }

  Future<void> _loadUserScopedData(String userId) async {
    _incidents = await _storage.getIncidents(userId);
    _checklistStatus = await _storage.getChecklistStatus(userId);
    _notes = await _storage.getPersonalNotes(userId);
    _bookmarkedIds = await _storage.getStringSet(userId, 'bookmarks');
    _completedScenarioIds = await _storage.getStringSet(
      userId,
      'completed_scenarios',
    );
    _completedAwarenessIds = await _storage.getStringSet(
      userId,
      'completed_awareness',
    );
    _lastQuizScore = await _storage.getLastQuizScore(userId);
  }

  Future<String?> register({
    required String displayName,
    required String username,
    required String role,
    required String passcode,
    String gradeOrSchoolNote = '',
  }) async {
    final existing = await _storage.findRegisteredUser(username);
    if (existing != null) {
      return 'An account with this username already exists on this device.';
    }

    final newUser = UserProfile(
      id: username.trim().toLowerCase(),
      displayName: displayName.trim(),
      username: username.trim(),
      role: role,
      gradeOrSchoolNote: gradeOrSchoolNote.trim(),
      isGuest: false,
      passcodeHash: LocalStorageService.hashSecret(passcode),
    );
    _currentUser = newUser;
    _isSessionUnlocked = true;
    await _storage.saveActiveUser(newUser);
    await _loadUserScopedData(newUser.id);
    notifyListeners();
    return null;
  }

  Future<String?> login({
    required String username,
    required String passcode,
  }) async {
    final existing = await _storage.findRegisteredUser(username);
    if (existing == null) {
      return 'No local account found for "$username". Please register or continue as Guest.';
    }
    final hash = LocalStorageService.hashSecret(passcode);
    if (existing.passcodeHash != hash) {
      return 'Incorrect passcode. Please try again.';
    }
    _currentUser = existing;
    _isSessionUnlocked = !existing.pinLockEnabled;
    await _storage.saveActiveUser(existing);
    await _loadUserScopedData(existing.id);
    notifyListeners();
    return null;
  }

  Future<void> continueAsGuest() async {
    final guest = UserProfile.guest();
    _currentUser = guest;
    _isSessionUnlocked = true;
    await _storage.saveActiveUser(guest);
    await _loadUserScopedData(guest.id);
    notifyListeners();
  }

  Future<void> updateProfile({
    required String displayName,
    required String role,
    required String gradeOrSchoolNote,
    String classAdvisorName = '',
    String classAdvisorContact = '',
    String classAdvisorUid = '',
    String classAdvisorEmail = '',
  }) async {
    final user = _currentUser;
    if (user == null) return;
    final updated = user.copyWith(
      displayName: displayName.trim(),
      role: role,
      gradeOrSchoolNote: gradeOrSchoolNote.trim(),
      classAdvisorName: classAdvisorName.trim(),
      classAdvisorContact: classAdvisorContact.trim(),
      classAdvisorUid: classAdvisorUid.trim(),
      classAdvisorEmail: classAdvisorEmail.trim(),
    );
    _currentUser = updated;
    await _storage.saveActiveUser(updated);
    notifyListeners();
  }

  Future<void> setThemePreference(String preference) async {
    final user = _currentUser;
    if (user == null) return;
    final updated = user.copyWith(themePreference: preference);
    _currentUser = updated;
    await _storage.saveActiveUser(updated);
    notifyListeners();
  }

  Future<void> setRemindersEnabled(bool enabled) async {
    final user = _currentUser;
    if (user == null) return;
    final updated = user.copyWith(remindersEnabled: enabled);
    _currentUser = updated;
    await _storage.saveActiveUser(updated);
    notifyListeners();
  }

  Future<void> enablePinLock(String pin) async {
    final user = _currentUser;
    if (user == null) return;
    final updated = user.copyWith(
      pinLockEnabled: true,
      pinHash: LocalStorageService.hashSecret(pin),
    );
    _currentUser = updated;
    _isSessionUnlocked = true;
    await _storage.saveActiveUser(updated);
    notifyListeners();
  }

  Future<void> disablePinLock() async {
    final user = _currentUser;
    if (user == null) return;
    final updated = user.copyWith(pinLockEnabled: false, pinHash: '');
    _currentUser = updated;
    _isSessionUnlocked = true;
    await _storage.saveActiveUser(updated);
    notifyListeners();
  }

  bool verifyPin(String pin) {
    final user = _currentUser;
    if (user == null || !user.pinLockEnabled) return true;
    final ok = user.pinHash == LocalStorageService.hashSecret(pin);
    if (ok) {
      _isSessionUnlocked = true;
      notifyListeners();
    }
    return ok;
  }

  void lockPersonalSpace() {
    if (_currentUser?.pinLockEnabled ?? false) {
      _isSessionUnlocked = false;
      notifyListeners();
    }
  }

  Future<void> addOrUpdateIncident(IncidentRecord record) async {
    final user = _currentUser;
    if (user == null) return;
    final idx = _incidents.indexWhere((e) => e.id == record.id);
    if (idx >= 0) {
      _incidents[idx] = record;
    } else {
      _incidents.insert(0, record);
    }
    _incidents.sort((a, b) => b.dateTime.compareTo(a.dateTime));
    await _storage.saveIncidents(user.id, _incidents);
    notifyListeners();
  }

  Future<void> deleteIncident(String id) async {
    final user = _currentUser;
    if (user == null) return;
    _incidents.removeWhere((e) => e.id == id);
    await _storage.saveIncidents(user.id, _incidents);
    notifyListeners();
  }

  Future<void> toggleChecklistItem(String itemId) async {
    final user = _currentUser;
    if (user == null) return;
    _checklistStatus[itemId] = !(_checklistStatus[itemId] ?? false);
    await _storage.saveChecklistStatus(user.id, _checklistStatus);
    notifyListeners();
  }

  Future<void> resetChecklist() async {
    final user = _currentUser;
    if (user == null) return;
    _checklistStatus.clear();
    await _storage.saveChecklistStatus(user.id, _checklistStatus);
    notifyListeners();
  }

  Future<void> addOrUpdateNote(PersonalNote note) async {
    final user = _currentUser;
    if (user == null) return;
    final idx = _notes.indexWhere((e) => e.id == note.id);
    if (idx >= 0) {
      _notes[idx] = note;
    } else {
      _notes.insert(0, note);
    }
    _notes.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    await _storage.savePersonalNotes(user.id, _notes);
    notifyListeners();
  }

  Future<void> deleteNote(String id) async {
    final user = _currentUser;
    if (user == null) return;
    _notes.removeWhere((e) => e.id == id);
    await _storage.savePersonalNotes(user.id, _notes);
    notifyListeners();
  }

  bool isBookmarked(String id) => _bookmarkedIds.contains(id);

  Future<void> toggleBookmark(String id) async {
    final user = _currentUser;
    if (user == null) return;
    if (_bookmarkedIds.contains(id)) {
      _bookmarkedIds.remove(id);
    } else {
      _bookmarkedIds.add(id);
    }
    await _storage.saveStringSet(user.id, 'bookmarks', _bookmarkedIds);
    notifyListeners();
  }

  Future<void> markAwarenessExplored(String id) async {
    final user = _currentUser;
    if (user == null) return;
    if (_completedAwarenessIds.add(id)) {
      await _storage.saveStringSet(
        user.id,
        'completed_awareness',
        _completedAwarenessIds,
      );
      notifyListeners();
    }
  }

  Future<void> markScenarioCompleted(String id) async {
    final user = _currentUser;
    if (user == null) return;
    if (_completedScenarioIds.add(id)) {
      await _storage.saveStringSet(
        user.id,
        'completed_scenarios',
        _completedScenarioIds,
      );
      notifyListeners();
    }
  }

  Future<void> saveQuizScore(int score) async {
    final user = _currentUser;
    if (user == null) return;
    _lastQuizScore = score;
    await _storage.saveLastQuizScore(user.id, score);
    notifyListeners();
  }

  Future<void> clearAllPersonalData() async {
    final user = _currentUser;
    if (user == null) return;
    await _storage.clearUserRecords(user.id);
    _incidents = [];
    _checklistStatus = {};
    _notes = [];
    _bookmarkedIds = {};
    _completedScenarioIds = {};
    _completedAwarenessIds = {};
    _lastQuizScore = null;
    notifyListeners();
  }

  Future<void> logout() async {
    await _storage.saveActiveUser(null);
    _currentUser = null;
    _incidents = [];
    _checklistStatus = {};
    _notes = [];
    _bookmarkedIds = {};
    _completedScenarioIds = {};
    _completedAwarenessIds = {};
    _lastQuizScore = null;
    _isSessionUnlocked = true;
    notifyListeners();
  }
}
