# StandUpa — School Bullying Reporting Preparation (Flutter Source)

**StandUpa** is a Flutter & Dart Android application in the **Legal Awareness** domain designed to help students, parents, and educators recognize school bullying, understand student rights and relevant Indian legal protections, document incidents privately, and prepare calm, organized reports.

## Modules Included
1. **Welcome & Authentication**: Splash screen, onboarding, local Sign In / Registration, and Guest access.
2. **Home Dashboard**: Personalized greeting, preparation progress bar, daily safety tip, and quick-access cards.
3. **Bullying Awareness**: Physical, Verbal, Social, Emotional, and Cyberbullying with definitions, examples, and warning signs.
4. **Know Your Rights**: Student rights, school responsibilities, Indian legal protections (RTE Sec 17, JJ Act 2015, IT Act 2000, POCSO Act 2012, CBSE/NCPCR guidelines), plain-language glossary, and official disclaimer.
5. **Reporting Preparation Guide**: 8-step guide + copyable sample reporting templates.
6. **Incident Documentation**: Full local CRUD (create, view, edit, delete, copy summary) with date/time, witnesses, and evidence references.
7. **Interactive Preparation Checklist**: Guided readiness tasks with completion tracking and next-step hints.
8. **Safety & Support**: Immediate danger steps, personal safety tips, trusted adult guidance, school reporting channels, and India emergency helplines (`1098`, `112`, `1930`, `100`).
9. **Real-Life Scenarios & Quiz**: Interactive scenarios + 6-question awareness quiz.
10. **My Personal Reference**: Bookmarked rights/articles, private personal notes CRUD, saved incidents, and optional 4-digit Privacy PIN lock.
11. **Help & Resources**: FAQs, awareness articles, official government portal links, and app usage guide.
12. **Profile & Settings**: Profile editing, Privacy PIN lock, Light/Dark theme, About, Terms & Privacy Policy, and Logout.

## Setup & Build Instructions

### Prerequisites
- Flutter SDK (`3.50.x` or newer)
- OpenJDK 17
- Android SDK (API 34–36)

### Run & Verify
```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test
```

### Build Release APK
```powershell
flutter build apk --release
```
Output APK:
- `Source-Code/build/app/outputs/flutter-apk/app-release.apk`
- Copied to `apk/StandUpa.apk` and `Source-Code/StandUpa.apk`

## Installing `StandUpa.apk` on an Android Phone

### Method 1: Direct Install on Phone
1. Copy `StandUpa.apk` to your Android phone (via USB, Drive, or local transfer).
2. Open your phone's **Files** app and tap `StandUpa.apk`.
3. If prompted, enable **Install unknown apps** for your Files app in Android Settings.
4. Tap **Install**, then open **StandUpa** from your app drawer.

### Method 2: Install via ADB (USB Debugging)
```powershell
adb install -r apk\StandUpa.apk
```
