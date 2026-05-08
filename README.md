# NoteSphere

NoteSphere is a production-grade Flutter notes app built as a technical assignment. It demonstrates clean architecture, feature-first modularity, Firebase Authentication, Cloud Firestore persistence, `Cubit` state management, `go_router` route guards, premium UI primitives, and a scalable folder structure that is ready for product growth.

## Highlights

- Clean architecture with `data`, `domain`, and `presentation` layers per feature
- Firebase Authentication with email/password, session persistence, and logout
- Firestore-backed notes with create, edit, delete, and live updates
- Debounced title search with optimized local filtering
- Centralized design system with theme tokens and reusable widgets
- `go_router` guarded navigation
- Dependency injection with `get_it`
- Loading shimmer states and polished onboarding-quality surfaces

## Tech Stack

- Flutter
- `flutter_bloc`
- `equatable`
- `firebase_core`
- `firebase_auth`
- `cloud_firestore`
- `firebase_storage`
- `flutter_screenutil`
- `google_fonts`
- `go_router`
- `get_it`
- `injectable`
- `injectable_generator`
- `build_runner`
- `shimmer`
- `intl`

## Architecture

Each feature is isolated behind domain contracts. Presentation depends on use cases, use cases depend on repositories, and repository implementations depend on Firebase data sources. This keeps the UI expressive without leaking persistence details into widgets.

### Layer responsibilities

- `data`: Firebase-facing models, data sources, repository implementations
- `domain`: entities, repository contracts, and use cases
- `presentation`: pages, widgets, cubits, and states
- `core`: theme, reusable widgets, validation, utilities, and cross-feature concerns
- `config`: router and route helpers
- `injection`: service registration

## Folder Structure

```text
lib/
├── config/
│   └── router/
├── core/
│   ├── common/
│   ├── error/
│   ├── theme/
│   ├── utils/
│   └── widgets/
├── features/
│   ├── auth/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   └── notes/
│       ├── data/
│       ├── domain/
│       └── presentation/
├── injection/
├── firebase_options.dart
├── app.dart
└── main.dart
```

## Project Creation Commands

### Step 1: Create the project

```bash
flutter create --org com.appcrew notesphere
cd notesphere
```

### Step 2: Install dependencies

```bash
flutter pub add flutter_bloc equatable firebase_core firebase_auth cloud_firestore firebase_storage flutter_screenutil google_fonts go_router get_it injectable shimmer intl
flutter pub add --dev injectable_generator build_runner
```

## Firebase Setup

This project follows the latest official FlutterFire CLI flow documented by Firebase. The commands below assume Android, iOS, and web support.

### Step 3: Install Firebase and FlutterFire tooling

```bash
npm install -g firebase-tools
firebase login
dart pub global activate flutterfire_cli
```

### Step 4: Configure Firebase for this app

```bash
flutterfire configure --project=YOUR_FIREBASE_PROJECT_ID --platforms=android,ios,web --android-package-name=com.appcrew.notesphere --ios-bundle-id=com.appcrew.notesphere --out=lib/firebase_options.dart
```

### Step 5: Place Android config

```bash
mv ~/Downloads/google-services.json android/app/google-services.json
```

### Step 6: Verify Firebase initialization

```bash
flutter pub get
flutter run
```

`main.dart` already initializes Firebase with:

```dart
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
```

### Firebase notes

- Re-run `flutterfire configure` whenever you add a platform or new Firebase product.
- The placeholder [lib/firebase_options.dart](/Users/jagadeesh/Documents/notesphere/lib/firebase_options.dart:1) should be replaced by the generated file from FlutterFire CLI.
- Use [android/app/google-services.json.example](/Users/jagadeesh/Documents/notesphere/android/app/google-services.json.example:1) only as a placement guide. The real file should be `android/app/google-services.json`.

## Firestore Data Model

### Collection

`notes`

### Document fields

- `id`
- `title`
- `content`
- `created_at`
- `updated_at`
- `user_id`

### Example note payload

```json
{
  "id": "a1b2c3",
  "title": "Quarterly roadmap",
  "content": "Refine launch sequence and align growth experiments.",
  "created_at": "timestamp",
  "updated_at": "timestamp",
  "user_id": "firebase-auth-uid"
}
```

## Firestore Security Rules

Rules live in [firestore.rules](/Users/jagadeesh/Documents/notesphere/firestore.rules:1).

```bash
firebase deploy --only firestore:rules
```

The project also includes [firestore.indexes.json](/Users/jagadeesh/Documents/notesphere/firestore.indexes.json:1) for the `user_id + updated_at` query path.

## Development Flow

### Generate files and verify code

```bash
flutter clean
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
```

### Build release APK

```bash
flutter clean
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter build apk --release
```

Release output:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## Navigation

- `/` splash and session resolution
- `/login` sign in
- `/signup` registration
- `/notes` protected notes list
- `/notes/new` protected note creation
- `/notes/:noteId/edit` protected note editing

`go_router` redirects authenticated users away from auth pages and keeps unauthenticated users out of protected routes.

## Notes on Performance

- Firestore stream is scoped by `user_id`
- Results are ordered by `updated_at desc`
- Search is debounced before local filtering
- Entities and states use `Equatable`
- `BlocSelector` reduces unnecessary rebuilds in the notes list
- Widgets are split into small focused units rather than deep trees

## Screenshots

Add screenshots here before submission:

- `assets/screenshots/auth.png`
- `assets/screenshots/notes-list.png`
- `assets/screenshots/editor.png`

## Submission Checklist

```bash
flutter clean
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter test
flutter build apk --release
```
