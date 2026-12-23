# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [64c8cb7] - 2026-12-23 12:00:00 IST

- **Progression**: `f7b5f36` --> `b9db870` --> `64c8cb7`
- **Old Commit Hash**: `b9db870`
- **New Commit Hash**: `64c8cb7`
- **Timestamp (IST)**: `2026-12-23 12:00:00 IST`
- **Commit Message**: `feat: add advisor replies and complaint deletion`

### Progression Summary
Added advisor replies to student complaints and let advisors delete their assigned complaints.
Added a student My Complaints screen showing status and advisor replies.
Updated Firestore rules to permit assigned-advisor reply and deletion actions only.
Rebuilt and updated the APK and app bundle.

### Keylogger Report
No keylogger `.log` file was generated or confirmed for this feature checkpoint.
The keylogger check remains unavailable under the current PowerShell script-signing policy.
No keylogger source or binary changes were included in this commit.

---

## [f7b5f36] - 2026-12-21 20:00:00 IST

- **Progression**: `b270ed1` --> `4bd9dc1` --> `f7b5f36`
- **Old Commit Hash**: `4bd9dc1`
- **New Commit Hash**: `f7b5f36`
- **Timestamp (IST)**: `2026-12-21 20:00:00 IST`
- **Commit Message**: `fix: add class advisor setup to complaint screen`

### Progression Summary
Added a Set Advisor action to the complaint screen.
Added direct advisor name, email, and Firebase UID editing before complaint submission.
Rebuilt and updated the public APK.

### Keylogger Report
No keylogger `.log` file was confirmed for this advisor setup update.
The keylogger check remains unavailable under the current PowerShell script-signing policy.
No keylogger source or binary changes were included.

---

## [b270ed1] - 2026-12-21 19:30:00 IST

- **Progression**: `8af7f0c` --> `5f1f813` --> `b270ed1`
- **Old Commit Hash**: `5f1f813`
- **New Commit Hash**: `b270ed1`
- **Timestamp (IST)**: `2026-12-21 19:30:00 IST`
- **Commit Message**: `fix: add Firestore complaint query indexes`

### Progression Summary
Added advisorUid and createdAt composite index deployment.
Added studentUid and createdAt composite index deployment.
Linked the Firestore indexes file in Firebase deployment configuration.

### Keylogger Report
No keylogger `.log` file was confirmed for this Firestore index update.
The keylogger check remains unavailable under the current PowerShell script-signing policy.
No keylogger source or binary changes were included.

---

## [8af7f0c] - 2026-12-21 16:30:00 IST

- **Progression**: `4ddc42d` --> `9e6e1dd` --> `8af7f0c`
- **Old Commit Hash**: `9e6e1dd`
- **New Commit Hash**: `8af7f0c`
- **Timestamp (IST)**: `2026-12-21 16:30:00 IST`
- **Commit Message**: `fix: improve advisor account creation feedback`

### Progression Summary
Improved advisor account creation validation and Firebase error messages.
Added account-created success feedback and a Copy Advisor UID action.
Rebuilt the APK with the advisor onboarding fixes.

### Keylogger Report
No keylogger `.log` file was confirmed for this advisor account update.
The keylogger check remains unavailable under the current PowerShell script-signing policy.
No keylogger source or binary changes were included.

---

## [4ddc42d] - 2026-12-21 16:00:00 IST

- **Progression**: `5afbe35` --> `eab24a5` --> `4ddc42d`
- **Old Commit Hash**: `eab24a5`
- **New Commit Hash**: `4ddc42d`
- **Timestamp (IST)**: `2026-12-21 16:00:00 IST`
- **Commit Message**: `fix: show complaint submission in prepare and support`

### Progression Summary
Made complaint submission a prominent card in the Prepare hub.
Added a visible complaint submission card to the Support hub.
Rebuilt the APK with the complaint navigation fix.

### Keylogger Report
No keylogger `.log` file was confirmed for this navigation update.
The keylogger check remains unavailable under the current PowerShell script-signing policy.
No keylogger source or binary changes were included.

---

## [5afbe35] - 2026-12-21 15:30:00 IST

- **Progression**: `5c8e155` --> `f29da8e` --> `5afbe35`
- **Old Commit Hash**: `f29da8e`
- **New Commit Hash**: `5afbe35`
- **Timestamp (IST)**: `2026-12-21 15:30:00 IST`
- **Commit Message**: `feat: add Firebase class advisor complaints`

### Progression Summary
Connected StandUpa to Firebase project standupa-complaints for complaint delivery.
Added anonymous student submission and email/password class-advisor inbox authentication.
Added Firestore complaint records, advisor status updates, security rules, and Firebase Android configuration.
Rebuilt and updated the release APK and app bundle with Firebase delivery support.

### Keylogger Report
No keylogger `.log` file was generated or confirmed for this feature checkpoint.
The keylogger check remains unavailable under the current PowerShell script-signing policy.
No keylogger source or binary changes were included in this commit.

---

## [5c8e155] - 2026-12-21 12:00:00 IST

- **Progression**: `46de61a` --> `32415a1` --> `5c8e155`
- **Old Commit Hash**: `32415a1`
- **New Commit Hash**: `5c8e155`
- **Timestamp (IST)**: `2026-12-21 12:00:00 IST`
- **Commit Message**: `feat: add class advisor complaint support`

### Progression Summary
Added class-advisor name and contact fields to the local student profile.
Added a complaint-to-class-advisor format to the reporting preparation guide.
Personalized copied complaint templates with the student's name, class, and advisor details.
Rebuilt and updated the release APK and app bundle.

### Keylogger Report
No keylogger `.log` file was generated or confirmed for this feature checkpoint.
The keylogger check remains unavailable under the current PowerShell script-signing policy.
No keylogger source or binary changes were included in this commit.

---

## [46de61a] - 2026-12-21 11:08:26 IST

- **Progression**: `46de61a`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `46de61a`
- **Timestamp (IST)**: `2026-12-21 11:08:26 IST`
- **Commit Message**: `feat: initial StandUpa release`

### Progression Summary
Created the StandUpa Flutter app repository with all 12 application modules and local offline storage.
Included Android release configuration, the 50.99 MB APK, and the 50.24 MB app bundle.
Configured JDK 17 and Android NDK 28.2.13676358 build prerequisites, and added IPv4 Gradle networking settings.

### Keylogger Report
No promoted keylogger `.log` file is available in `setup/keylogger/Windows/logs/` for this checkpoint.
The folder contains only `.gitkeep`, and no keylogger session was started or logging confirmed.
The keylogger check script was not executed because PowerShell blocks it under the current script-signing policy.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
