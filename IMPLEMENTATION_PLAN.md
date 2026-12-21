# StandUpa — Implementation Plan

## 1. Goal & Scope
**StandUpa** is an offline-first Android mobile application built with Flutter and Dart in the **Legal Awareness** domain for **School Bullying Reporting Preparation**.

- **Problem:** Many students are unsure of their basic rights, how to recognize different forms of school bullying, or how to prepare and submit an effective, well-documented report to trusted adults or authorities.
- **Outcome:** StandUpa explains bullying awareness, student rights, Indian legal protections, safety guidance, and step-by-step reporting preparation in plain, student-friendly language, paired with interactive tools (incident documentation, guided preparation checklist, real-life scenario quizzes, and a privacy-protected personal reference) that work offline on Android and produce `StandUpa.apk`.

---

## 2. Architecture, Screens & Navigation

### Root Flow
1. **Splash Screen** (`/splash`) — Branded StandUpa logo, calming blue-purple gradient, auto-routes based on onboarding/auth/PIN lock state.
2. **Welcome / Onboarding** (`/welcome`) — Explains StandUpa's purpose, privacy-first local storage, and educational disclaimer.
3. **Auth Screens** (`/auth`) — Sign In, Create Account (local profile with hashed passcode), and **Continue as Guest** option.
4. **Optional Privacy PIN Gate** — Protects saved incident records and personal notes when privacy lock is enabled.

### Main App Shell (Bottom Navigation — 5 Destinations)
1. **Home** (`HomeDashboardScreen`) — Personalized greeting, overall preparation progress card, bullying awareness highlights, safety tip of the day, and quick-access cards to all 12 modules.
2. **Learn** (`LearnHubScreen`) — Tabbed/card hub for:
   - **Bullying Awareness** (Physical, Verbal, Social, Emotional, Cyberbullying with examples, recognition signs, visual cards)
   - **Know Your Rights** (Student rights, school responsibilities, Indian legal protections & official guidelines—NCPCR, CBSE/NCERT guidelines, JJ Act, POCSO Act, IT Act—plain-language legal glossary, official links, clear educational vs. legal-advice notice)
   - **Real-Life Scenarios & Quiz** (Interactive scenarios + multi-question knowledge quiz with explanations)
3. **Prepare** (`PrepareHubScreen`) — Hub for:
   - **Reporting Preparation Guide** (8-step preparation walkthrough + copyable sample reporting formats)
   - **Incident Documentation** (Create, view, edit, delete private incident records)
   - **Interactive Preparation Checklist** (Guided questions, task completion, progress tracking, next-step recommendations)
4. **Support** (`SupportHubScreen`) — Hub for:
   - **Safety & Support** (Immediate danger action banner, personal safety rules, trusted adult & parent/teacher guidance, school reporting channels, emergency helplines: 112, 1098 Childline, 1930 Cyber Crime, 100)
   - **Help & Resources** (FAQs, awareness articles, official government portal links, app usage guide)
5. **My Space** (`PersonalSpaceHubScreen`) — Hub for:
   - **My Personal Reference** (Bookmarked rights/articles, saved incident records, private personal notes CRUD, saved checklist status, completed scenario activities, privacy lock toggle)
   - **Profile & Settings** (View/edit profile, privacy lock PIN setup, reminder/notification preferences, Light/Dark theme switcher, About StandUpa, Terms & Privacy Policy, Logout)

---

## 3. Data Model & Local Persistence (Offline-First)

All sensitive student records stay **100% local on the device** (via `shared_preferences` / `sqflite` or structured JSON in app-private storage, never auto-shared externally).

| Model | Fields | Persistence |
|---|---|---|
| `UserProfile` | `id`, `name`, `role` (Student/Parent/Guest), `gradeOrInfo`, `isGuest`, `passcodeHash`, `pinLockEnabled`, `pinHash`, `remindersEnabled`, `themeMode` | Local `SharedPreferences` |
| `IncidentRecord` | `id`, `title`, `dateTime`, `location`, `bullyingType`, `description`, `witnesses`, `evidenceRefs`, `notes`, `createdAt`, `updatedAt` | Local JSON store (`SharedPreferences` / SQLite) |
| `ChecklistItem` | `id`, `stepOrder`, `title`, `guidedQuestion`, `instruction`, `nextStepHint`, `isCompleted` | Local persisted state |
| `PersonalNote` | `id`, `title`, `content`, `category`, `updatedAt` | Local JSON store |
| `LearningProgress` | `completedModuleIds`, `bookmarkedResourceIds`, `quizScores`, `completedScenarioIds` | Local persisted state |

---

## 4. Theme & Folder Structure (`Source-Code/lib/`)

- **Theme:** Material 3 (`useMaterial3: true`), calming **Blue (`#2563EB`)**, **Purple (`#7C3AED`)**, and **White / Soft Slate (`#F8FAFC`)** palette, full Light & Dark themes, rounded `16px` cards, accessible typography, responsive layout, empty/loading/error states, and zero non-functional placeholder buttons.
- **Package ID & App Name:** `com.standupa.app`, App Name: `StandUpa`.

```text
Source-Code/lib/
├── main.dart
├── app.dart
├── core/
│   ├── theme/app_theme.dart
│   ├── constants/app_constants.dart
│   ├── storage/local_storage_service.dart
│   └── utils/validators.dart
├── models/
│   ├── user_profile.dart
│   ├── incident_record.dart
│   ├── checklist_item.dart
│   ├── personal_note.dart
│   └── awareness_content.dart
├── data/
│   ├── bullying_types_data.dart
│   ├── rights_and_laws_data.dart
│   ├── reporting_guide_data.dart
│   ├── scenarios_quiz_data.dart
│   ├── safety_support_data.dart
│   └── help_resources_data.dart
├── providers/
│   └── app_state.dart
├── widgets/
│   ├── module_card.dart
│   ├── disclaimer_banner.dart
│   ├── empty_state_widget.dart
│   ├── progress_summary_card.dart
│   └── pin_lock_dialog.dart
└── screens/
    ├── auth/ (splash_screen.dart, welcome_screen.dart, auth_screen.dart)
    ├── dashboard/ (main_shell.dart, home_dashboard_screen.dart)
    ├── awareness/ (learn_hub_screen.dart, bullying_awareness_screen.dart, know_your_rights_screen.dart, scenarios_quiz_screen.dart)
    ├── prepare/ (prepare_hub_screen.dart, reporting_guide_screen.dart, incident_list_screen.dart, incident_form_screen.dart, incident_detail_screen.dart, checklist_screen.dart)
    ├── support/ (support_hub_screen.dart, safety_support_screen.dart, help_resources_screen.dart)
    └── personal/ (personal_space_hub_screen.dart, personal_reference_screen.dart, profile_settings_screen.dart)
```

---

## 5. Milestones & Verification

| Milestone | Delivers | Verification |
|---|---|---|
| **M1** | Project scaffold, Material 3 Light/Dark theme, local storage service, models, `AppState`, Splash, Welcome, Auth + Guest access | `flutter analyze`, `flutter test` |
| **M2** | Main Shell (5-tab BottomNav), Home Dashboard with personalized greeting, progress card, highlights, safety tips, all-module cards | `flutter analyze`, `flutter test` |
| **M3** | Module 3 (Bullying Awareness), Module 4 (Know Your Rights + Indian legal references + glossary + disclaimer), Module 9 (Real-Life Scenarios + Quiz) | `flutter analyze`, `flutter test` |
| **M4** | Module 5 (Reporting Prep Guide + sample formats), Module 6 (Incident Documentation CRUD + validation), Module 7 (Interactive Checklist) | `flutter analyze`, `flutter test` |
| **M5** | Module 8 (Safety & Support + Immediate Danger guide + helplines), Module 10 (My Personal Reference + Notes + PIN Lock), Module 11 (Help & Resources), Module 12 (Profile & Settings) | `flutter analyze`, `flutter test` |
| **M6** | Custom StandUpa Android launcher icon, Android manifest/Gradle config (`StandUpa`), widget/unit tests, `flutter build apk --release`, output `StandUpa.apk`, `README.md` | `flutter analyze`, `flutter test`, `flutter build apk --release` |

---

## 6. Risks & Notes
- Installing Flutter SDK, OpenJDK 17, and Android SDK command-line tools on Windows requires ~3–4 GB of downloads and Gradle cache space (`C:` has ~32 GB free).
- Git repository initialization (`git init`) is pending if commit/changelog tracking is needed.
