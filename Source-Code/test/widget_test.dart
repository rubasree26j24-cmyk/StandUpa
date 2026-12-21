import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:standupa/app.dart';
import 'package:standupa/models/incident_record.dart';
import 'package:standupa/models/personal_note.dart';
import 'package:standupa/providers/app_state.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('AppState supports registration, login, incident CRUD, checklist, notes, and PIN lock', () async {
    final state = AppState();
    await state.initialize();

    expect(state.isInitialized, isTrue);
    expect(state.isLoggedIn, isFalse);

    await state.completeOnboarding();
    expect(state.onboardingSeen, isTrue);

    final regErr = await state.register(
      displayName: 'Ananya',
      username: 'ananya1',
      role: 'Student',
      passcode: '1234',
      gradeOrSchoolNote: 'Class 9A',
    );
    expect(regErr, isNull);
    expect(state.isLoggedIn, isTrue);
    expect(state.currentUser?.displayName, 'Ananya');

    final now = DateTime(2026, 12, 18, 13, 30);
    final record = IncidentRecord(
      id: 'inc_1',
      title: 'Hallway verbal teasing',
      dateTime: now,
      location: 'Science Block Corridor',
      type: BullyingType.verbal,
      description: 'Mocked loudly in front of classmates during lunch break.',
      witnesses: 'Riya (9A)',
      evidenceRefs: 'Written note',
      notes: 'Talk to counselor',
      createdAt: now,
      updatedAt: now,
    );
    await state.addOrUpdateIncident(record);
    expect(state.incidents.length, 1);

    await state.toggleChecklistItem('chk_safe_now');
    expect(state.completedChecklistCount, 1);

    await state.addOrUpdateNote(
      PersonalNote(
        id: 'note_1',
        title: 'Counselor Room',
        category: 'Trusted Adults',
        content: 'Room 104, Ms. Nair',
        updatedAt: now,
      ),
    );
    expect(state.notes.length, 1);

    await state.enablePinLock('4321');
    state.lockPersonalSpace();
    expect(state.isSessionUnlocked, isFalse);
    expect(state.verifyPin('0000'), isFalse);
    expect(state.verifyPin('4321'), isTrue);
    expect(state.isSessionUnlocked, isTrue);

    await state.deleteIncident('inc_1');
    expect(state.incidents, isEmpty);

    await state.logout();
    expect(state.isLoggedIn, isFalse);

    final badLogin = await state.login(username: 'ananya1', passcode: '9999');
    expect(badLogin, isNotNull);

    final okLogin = await state.login(username: 'ananya1', passcode: '1234');
    expect(okLogin, isNull);
    expect(state.notes.length, 1);

    await state.updateProfile(
      displayName: 'Ananya',
      role: 'Student',
      gradeOrSchoolNote: 'Class 9A',
      classAdvisorName: 'Ms. Nair',
      classAdvisorContact: 'advisor@school.example',
    );
    expect(state.currentUser?.classAdvisorName, 'Ms. Nair');
    expect(state.currentUser?.classAdvisorContact, 'advisor@school.example');
  });

  testWidgets('StandUpa renders welcome, guest login, dashboard, and modules', (
    tester,
  ) async {
    final state = AppState();
    await state.initialize();

    await tester.pumpWidget(StandUpaApp(appState: state));
    await tester.pumpAndSettle();

    expect(find.text('Skip'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('Continue as Guest (No Sign-Up Needed)'), findsOneWidget);
    await tester.tap(find.text('Continue as Guest (No Sign-Up Needed)'));
    await tester.pumpAndSettle();

    expect(find.text('Hi, Guest Student'), findsOneWidget);
    expect(find.text('Quick Access Modules'), findsOneWidget);

    await tester.ensureVisible(find.text('Bullying Awareness'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bullying Awareness'));
    await tester.pumpAndSettle();
    expect(find.text('Recognize the 5 Types of Bullying'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Learn'));
    await tester.pumpAndSettle();
    expect(find.text('Know Your Rights'), findsOneWidget);

    await tester.tap(find.text('Know Your Rights'));
    await tester.pumpAndSettle();
    expect(find.text('Educational Awareness vs. Legal Advice'), findsOneWidget);
  });
}
