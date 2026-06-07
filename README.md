# TaskFlow — Task Management App

A task management app for gig workers built with Flutter, Firebase, and BLoC.

## Features

- Email/password authentication via Firebase Auth
- Create, edit, delete, and complete tasks
- Task fields: title, description, due date, priority (low / medium / high)
- Tasks grouped by date: Today, Tomorrow, This week, Upcoming
- Filter tasks by priority and completion status
- Sorted by due date (earliest first)
- Swipe to delete with Dismissible
- Clean Architecture (data / domain / presentation)
- BLoC state management
- Real-time sync via Firestore streams

## Project Structure

```
lib/
├── core/
│   ├── di/            # GetIt service locator
│   └── theme/         # App colors, typography, input styles
├── data/
│   ├── models/        # Firestore serialization (TaskModel)
│   └── repositories/  # AuthRepositoryImpl, TaskRepositoryImpl
├── domain/
│   ├── entities/      # TaskEntity, TaskPriority, TaskStatus
│   └── repositories/  # Abstract interfaces
└── presentation/
    ├── bloc/
    │   ├── auth/      # AuthBloc, AuthEvent, AuthState
    │   └── task/      # TaskBloc, TaskEvent, TaskState
    ├── screens/
    │   ├── auth/      # SplashScreen, LoginScreen, RegisterScreen
    │   └── tasks/     # HomeScreen, AddTaskScreen
    └── widgets/       # TaskCard, FilterChipBar
```

## Setup

### 1. Firebase Project

1. Create a project at [console.firebase.google.com](https://console.firebase.google.com)
2. Enable **Email/Password** under Authentication → Sign-in method
3. Create a **Firestore Database** (start in test mode, then apply rules below)
4. Run `flutterfire configure` to generate `lib/firebase_options.dart`

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

### 2. Firestore Security Rules

Deploy `firestore.rules` from the project root, or paste into the Firebase console:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /tasks/{taskId} {
      allow read, write: if request.auth != null && request.auth.uid == resource.data.userId;
      allow create: if request.auth != null && request.auth.uid == request.resource.data.userId;
    }
  }
}
```

### 3. Firestore Index

The task query uses `userId` + `orderBy dueDate`. Create a composite index in Firebase console:

- Collection: `tasks`
- Fields: `userId` (Ascending), `dueDate` (Ascending)

Or click the auto-generated link in the debug console on first run.

### 4. Run

```bash
flutter pub get
flutter run
```

## Dependencies

| Package | Purpose |
|---|---|
| `firebase_core`, `firebase_auth`, `cloud_firestore` | Backend |
| `flutter_bloc`, `equatable` | State management |
| `get_it` | Dependency injection |
| `google_fonts` | Poppins typography |
| `intl` | Date formatting |
| `uuid` | Task ID generation |
