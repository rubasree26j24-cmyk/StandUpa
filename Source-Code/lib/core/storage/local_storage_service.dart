import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/incident_record.dart';
import '../../models/personal_note.dart';
import '../../models/user_profile.dart';

class LocalStorageService {
  static const String _keyOnboardingSeen = 'standupa_onboarding_seen';
  static const String _keyActiveUser = 'standupa_active_user';
  static const String _keyRegisteredUsers = 'standupa_registered_users';

  String _userScopeKey(String userId, String suffix) =>
      'standupa_u_${userId}_$suffix';

  static String hashSecret(String input) {
    final bytes = utf8.encode('standupa_salt::$input');
    return sha256.convert(bytes).toString();
  }

  Future<bool> hasSeenOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyOnboardingSeen) ?? false;
  }

  Future<void> setOnboardingSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyOnboardingSeen, true);
  }

  Future<UserProfile?> getActiveUser() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_keyActiveUser);
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return UserProfile.fromJson(decoded);
    } catch (_) {
      return null;
    }
  }

  Future<void> saveActiveUser(UserProfile? user) async {
    final prefs = await SharedPreferences.getInstance();
    if (user == null) {
      await prefs.remove(_keyActiveUser);
      return;
    }
    await prefs.setString(_keyActiveUser, jsonEncode(user.toJson()));
    if (!user.isGuest) {
      await _upsertRegisteredUser(prefs, user);
    }
  }

  Future<Map<String, UserProfile>> _getRegisteredUsersMap(
    SharedPreferences prefs,
  ) async {
    final raw = prefs.getString(_keyRegisteredUsers);
    if (raw == null || raw.isEmpty) return {};
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return map.map(
        (key, value) => MapEntry(
          key,
          UserProfile.fromJson(value as Map<String, dynamic>),
        ),
      );
    } catch (_) {
      return {};
    }
  }

  Future<void> _upsertRegisteredUser(
    SharedPreferences prefs,
    UserProfile user,
  ) async {
    final users = await _getRegisteredUsersMap(prefs);
    users[user.username.toLowerCase()] = user;
    final encoded = jsonEncode(
      users.map((key, value) => MapEntry(key, value.toJson())),
    );
    await prefs.setString(_keyRegisteredUsers, encoded);
  }

  Future<UserProfile?> findRegisteredUser(String username) async {
    final prefs = await SharedPreferences.getInstance();
    final users = await _getRegisteredUsersMap(prefs);
    return users[username.trim().toLowerCase()];
  }

  Future<List<IncidentRecord>> getIncidents(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_userScopeKey(userId, 'incidents'));
    if (raw == null || raw.isEmpty) return [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      final records = list
          .map((e) => IncidentRecord.fromJson(e as Map<String, dynamic>))
          .toList();
      records.sort((a, b) => b.dateTime.compareTo(a.dateTime));
      return records;
    } catch (_) {
      return [];
    }
  }

  Future<void> saveIncidents(
    String userId,
    List<IncidentRecord> incidents,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(incidents.map((e) => e.toJson()).toList());
    await prefs.setString(_userScopeKey(userId, 'incidents'), encoded);
  }

  Future<Map<String, bool>> getChecklistStatus(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_userScopeKey(userId, 'checklist'));
    if (raw == null || raw.isEmpty) return {};
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return map.map((key, value) => MapEntry(key, value == true));
    } catch (_) {
      return {};
    }
  }

  Future<void> saveChecklistStatus(
    String userId,
    Map<String, bool> status,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _userScopeKey(userId, 'checklist'),
      jsonEncode(status),
    );
  }

  Future<List<PersonalNote>> getPersonalNotes(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_userScopeKey(userId, 'notes'));
    if (raw == null || raw.isEmpty) return [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      final notes = list
          .map((e) => PersonalNote.fromJson(e as Map<String, dynamic>))
          .toList();
      notes.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
      return notes;
    } catch (_) {
      return [];
    }
  }

  Future<void> savePersonalNotes(
    String userId,
    List<PersonalNote> notes,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(notes.map((e) => e.toJson()).toList());
    await prefs.setString(_userScopeKey(userId, 'notes'), encoded);
  }

  Future<Set<String>> getStringSet(String userId, String suffix) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_userScopeKey(userId, suffix)) ?? [];
    return list.toSet();
  }

  Future<void> saveStringSet(
    String userId,
    String suffix,
    Set<String> values,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _userScopeKey(userId, suffix),
      values.toList(),
    );
  }

  Future<int?> getLastQuizScore(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_userScopeKey(userId, 'quiz_score'));
  }

  Future<void> saveLastQuizScore(String userId, int score) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_userScopeKey(userId, 'quiz_score'), score);
  }

  Future<void> clearUserRecords(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userScopeKey(userId, 'incidents'));
    await prefs.remove(_userScopeKey(userId, 'checklist'));
    await prefs.remove(_userScopeKey(userId, 'notes'));
    await prefs.remove(_userScopeKey(userId, 'bookmarks'));
    await prefs.remove(_userScopeKey(userId, 'completed_scenarios'));
    await prefs.remove(_userScopeKey(userId, 'completed_awareness'));
    await prefs.remove(_userScopeKey(userId, 'quiz_score'));
  }
}
