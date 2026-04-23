# Cola Draw

A real-time collaborative whiteboard built with Flutter, Firebase Authentication (anonymous sign-in), and Cloud Firestore.

## Features

- Join or create a room by entering a room name.
- Real-time shared drawing synced through Firestore.
- Per-user undo (removes only your last stroke).
- Per-user clear (removes only your own strokes).
- Color picker and adjustable stroke width.
- Pan/zoom canvas with `InteractiveViewer`.

## Tech Stack

- Flutter
- `flutter_bloc` (state management)
- Firebase Core
- Firebase Authentication (anonymous)
- Cloud Firestore

## Project Structure

```text
lib/
  main.dart
  data/
    models/drawn_line.dart
    repositories/drawing_repository.dart
    services/auth_service.dart
  features/drawing/
    cubit/
      drawing_cubit.dart
      drawing_state.dart
    view/
      home_page.dart
      drawing_page.dart
      widgets/
        canvas_painter.dart
        color_palette.dart
```

## How It Works

1. App starts and initializes Firebase.
2. User is signed in anonymously.
3. User enters a room ID (document ID in Firestore under `drawings/{roomId}`).
4. Drawing updates are streamed live and rendered on the canvas.
5. Stroke actions update Firestore for all connected users in that room.

## Prerequisites

- Flutter SDK (project uses Dart SDK `^3.9.2`)
- A Firebase project
- Android setup with `android/app/google-services.json`

## Firebase Setup

1. Create a Firebase project.
2. Enable Authentication:
   - Sign-in method: `Anonymous`
3. Enable Cloud Firestore.
4. Add your Android app in Firebase and place `google-services.json` at:
   - `android/app/google-services.json`
5. Ensure package name matches your app ID (`com.example.cola_draw` by default).

### Suggested Firestore Rules (Development)

Use strict rules for production, but this can help while developing:

```txt
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /drawings/{roomId} {
      allow read, write: if request.auth != null;
    }
  }
}
```

## Run Locally

```bash
flutter pub get
flutter run
```

## Data Model

Each room document (`drawings/{roomId}`) stores:

```json
{
  "lines": [
    {
      "path": [{"dx": 10.0, "dy": 30.0}],
      "color": 4294967295,
      "width": 4.0,
      "userId": "firebase_uid"
    }
  ]
}
```


