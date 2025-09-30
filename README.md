# Notes App with Push Notifications

A Flutter application for note-taking with integrated push notification functionality using Firebase Cloud Messaging (FCM) and local notifications.

## Features

- 📝 **Full Note-Taking Functionality**
  - Create, read, update, and delete notes
  - Persistent storage using SharedPreferences
  - Beautiful Material 3 UI design

- 🔔 **Push Notifications**
  - Firebase Cloud Messaging (FCM) integration
  - Local notifications using flutter_local_notifications
  - Automatic notification when adding new notes
  - Background and foreground notification handling

- 🎨 **Modern UI/UX**
  - Material 3 design
  - Indonesian language interface
  - Responsive layouts
  - Date formatting (today, yesterday, etc.)

## Notification Features

Every time a user adds a new note, the app sends a local notification with:
- **Title**: "Catatan Baru"
- **Message**: "Catatan baru telah berhasil ditambahkan!"

## Tech Stack

- Flutter SDK
- Firebase Core & Firebase Messaging
- flutter_local_notifications
- Provider (State Management)
- SharedPreferences (Data Persistence)

## Installation

1. Clone this repository
```bash
git clone https://github.com/brambrc/notification.git
cd notification
```

2. Install dependencies
```bash
flutter pub get
```

3. Configure Firebase
   - Replace `android/app/google-services.json` with your Firebase project configuration
   - Ensure your Firebase project has Cloud Messaging enabled

4. Run the app
```bash
flutter run
```

## Requirements

- Flutter SDK 3.8.1 or higher
- Android SDK (minSdk 21)
- NDK version 27.0.12077973
- Firebase project with Cloud Messaging enabled

## Project Structure

```
lib/
├── main.dart                      # App entry point
├── models/
│   └── note.dart                  # Note data model
├── services/
│   ├── notification_service.dart  # FCM & local notifications
│   └── notes_service.dart         # Notes management
└── screens/
    ├── notes_screen.dart          # Main notes list
    └── add_edit_note_screen.dart  # Add/edit notes
```

## Permissions

The app requires the following Android permissions:
- `INTERNET` - For Firebase connectivity
- `WAKE_LOCK` - For background notifications
- `VIBRATE` - For notification alerts
- `POST_NOTIFICATIONS` - For Android 13+ notification display

## License

This project is created for educational purposes.

## Author

Created as part of Flutter development learning project.