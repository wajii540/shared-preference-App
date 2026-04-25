# Week 2 Task - Flutter App

A Flutter application demonstrating state management, local data persistence, and navigation between multiple screens.

## Overview

This project showcases two main features:
- **Counter App**: A simple counter application that persists values locally
- **Task Manager**: A daily task management system with persistent storage

## Features

### Counter Screen
- Increment counter with floating action button
- Save counter value to local storage
- Load previously saved counter value
- Persistent state across app restarts

### Task Screen
- Add new tasks via dialog
- Mark tasks as complete with checkboxes
- Visual feedback (strikethrough) for completed tasks
- Delete functionality (via unchecking)
- All tasks persisted locally

## Project Structure

```
lib/
├── main.dart          # App entry point
├── screens.dart       # Navigation hub between features
├── counter.dart       # Counter screen implementation
└── task.dart          # Task manager screen implementation
```

## Technologies & Packages

- **Flutter**: UI framework
- **SharedPreferences**: Local data persistence (key-value storage)
- **dart:convert**: JSON encoding/decoding for task data

## Getting Started

### Prerequisites
- Flutter SDK (latest stable version)
- Android Studio / Xcode or any compatible IDE

### Installation

1. Clone or extract the project:
   ```bash
   cd week2_task
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

## How to Use

### Counter App
1. Tap the "Go to Counter Screen" button
2. Use the **+** floating action button to increment the counter
3. Click "Save Value" to persist the counter to storage
4. Click "Get Value" to load the last saved counter value

### Task Manager
1. Tap the "Go to Task Screen" button
2. Click the **+** icon to add a new task
3. Check the checkbox to mark tasks as complete
4. Completed tasks show with a strikethrough effect

## Code Highlights

### Data Persistence (SharedPreferences)

**Saving tasks:**
```dart
Future<void> saveTasks() async {
  final prefs = await SharedPreferences.getInstance();
  String data = jsonEncode(tasks);
  await prefs.setString("tasks", data);
}
```

**Loading tasks:**
```dart
Future<void> loadTasks() async {
  final prefs = await SharedPreferences.getInstance();
  String? data = prefs.getString("tasks");
  if (data != null) {
    setState(() {
      tasks = List<Map<String, dynamic>>.from(jsonDecode(data));
    });
  }
}
```

## Future Enhancements

- Task deletion functionality
- Task editing capability
- Due date management
- Task categories/tags
- Dark mode support
- Cloud backup integration

## Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [SharedPreferences Package](https://pub.dev/packages/shared_preferences)
- [Flutter State Management](https://docs.flutter.dev/development/data-and-backend/state-mgmt)

## License

This project is open source and available for educational purposes.
