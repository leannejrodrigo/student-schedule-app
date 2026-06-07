# 📅 Student Schedule App

A Flutter mobile app for students to view and search their weekly class schedule. Built using Flutter and Dart, with schedule data loaded from a local CSV file.

---

## 📱 Screenshots

| Drawer Menu | Schedule View | Search |
|---|---|---|
| ![Drawer]({lib,assets,screenshots}/drawer.jpeg) | ![Schedule]({lib,assets,screenshots}/schedule.jpeg) | ![Search]({lib,assets,screenshots}/search.jpeg) |

---

## ✨ Features

- 📋 **Full Schedule Table** — displays Day, Course Name, Course Code, Instructor, Classroom, and Timings
- 🔍 **Live Search** — filter by course name, instructor, or classroom as you type
- 📂 **CSV-Powered Data** — schedule loads from a local CSV file, easy to update
- 🗂️ **Drawer Navigation** — side menu with access to Schedule, Notes, and Reminders
- 📝 **Add Notes** — write and save notes per session
- ⏰ **Add Reminders** — set time-based reminders for upcoming classes

---

## 🛠️ Built With

- [Flutter](https://flutter.dev/) — cross-platform mobile framework
- [Dart](https://dart.dev/) — programming language
- [`csv`](https://pub.dev/packages/csv) — CSV parsing package

---

## 📁 Project Structure

```
lib/
└── main.dart            # All screens: Schedule, Notes, Reminders, Drawer

assets/
└── schedule.csv         # Timetable data file

screenshots/
├── schedule.jpeg
├── search.jpeg
└── drawer.jpeg
```

---

## 🚀 Running This Project Locally

Want to run this app on your own machine? Follow these steps:

### 1. Install Flutter
Go to [flutter.dev/get-started](https://docs.flutter.dev/get-started/install) and follow the instructions for your operating system (Windows, Mac, or Linux).

### 2. Install an Editor
Download [VS Code](https://code.visualstudio.com/) and install the **Flutter** and **Dart** extensions from the Extensions tab.

### 3. Set Up a Device
You can run the app on:
- Your Android phone (enable Developer Mode and connect via USB), or
- An Android emulator (set one up through VS Code or Android Studio)

### 4. Clone & Run

```bash
git clone https://github.com/YOUR_USERNAME/student-schedule-app.git
cd student-schedule-app
flutter pub get
flutter run
```

`flutter pub get` downloads the required packages, and `flutter run` launches the app on your connected device or emulator.

---

## 📄 CSV Format

The app reads from `assets/schedule.csv`. Each row is one class period:

```
Day, Course Name, Course Code, Instructor, Classroom, Timings
```

Example:
```
Monday class 1, Calculus 1, MTH 112, Dr. Smith, Room 204, 8:00 AM - 9:30 AM
Tuesday class 1, Anatomy 111, BIO 111, Dr. Fatima, Room 210, 8:00 AM - 9:30 AM
```

---

## 📜 License

This project is licensed under the [MIT License](LICENSE) — meaning anyone is free to use, copy, or modify this code as long as they credit the original author (you).
