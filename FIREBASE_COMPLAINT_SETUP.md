# Firebase Complaint Delivery Setup

## Required Firebase services

1. Create or enable the Firebase project for Android package `com.standupa.standupa`.
2. Enable **Firebase Authentication** with Email/Password for class advisors.
3. Enable **Firestore Database** in production mode.
4. Add the Android app to Firebase and generate `google-services.json` under `Source-Code/android/app/`.
5. Deploy `firestore.rules` with Firebase CLI.

## Firebase advisor accounts

Each class advisor must receive a Firebase Authentication account. Assign the Firebase custom claim:

```text
role = advisor
```

Store the advisor Firebase UID in the student's StandUpa profile.

## Student identities

Students are signed in anonymously only when submitting a complaint.
The complaint stores the student's Firebase UID plus the student-entered name and class.

## Security behavior

- Students may create complaints for their own UID.
- Students may read only their own complaints.
- Advisors may read and update only complaints assigned to their UID.
- Advisors may update only `status` and `updatedAt`.
- Complaint deletion is disabled.

## Deploy rules

```powershell
firebase use standupa-complaints
firebase deploy --only firestore:rules
```

## Android configuration

After Firebase project registration succeeds, run:

```powershell
cd Source-Code
flutterfire configure --project standupa-complaints --platforms android
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```
