# Quiz App — Activity 15

**Alex Henriquez**

A Flutter quiz app that fetches trivia questions from the QuizAPI and lets users test their knowledge with instant feedback and score tracking.

## Features

- Fetches 10 questions per session from QuizAPI
- Multiple choice answers with correct/incorrect color feedback
- Score tracked throughout the quiz
- Results screen with performance message
- Error handling for network failures
- Progress bar showing quiz advancement

## How to Run

1. Get a free API key from [quizapi.io](https://quizapi.io)
2. Install dependencies:
   ```bash
   npm install
   flutter pub get
   ```
3. Run in debug mode:
   ```bash
   flutter run
   ```
4. Build release APK:
   ```bash
   flutter build apk --release --dart-define=QUIZ_API_KEY=YOUR_API_KEY
   ```
   APK will be at: `build/app/outputs/flutter-apk/app-release.apk`

## Project Structure

```
quiz_app/
├── lib/
│   ├── app_config.dart
│   ├── main.dart
│   ├── models/
│   │   └── question.dart
│   ├── services/
│   │   └── trivia_service.dart
│   └── screens/
│       ├── quiz_screen.dart
│       └── result_screen.dart
├── android/
│   └── app/src/main/AndroidManifest.xml  ← INTERNET permission
├── pubspec.yaml  ← http dependency
└── README.md
```

## Tech Stack

- Flutter 3 / Dart
- `http` package for API calls
- QuizAPI for trivia questions
