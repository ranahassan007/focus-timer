# Focus Timer

<p align="center">
  <img src="docs/screenshots/app_icon.png" alt="Focus Timer app icon" width="120" />
</p>

<p align="center">
  <strong>Flutter Focus Timer</strong> with intervals, progress UI, SQLite history, settings, and splash branding.<br/>
  Built by <strong>RHproductions</strong> · <a href="mailto:ranahassan007@yahoo.com">ranahassan007@yahoo.com</a>
</p>

<p align="center">
  <img src="docs/screenshots/logo.png" alt="Focus Timer logo" width="420" />
</p>

---

## Overview

**Focus Timer** is an Android practice app made with **Flutter & Dart**. It helps students and builders complete deep-work sessions using timed focus and break blocks, then saves every finished round in a local **SQLite** database.

| Feature | Details |
|---|---|
| Focus / Break intervals | 15 · 25 · 45 min focus, 5 · 10 min break (+/− 1 min adjust) |
| Progress UI | Circular ring + linear progress bar |
| Database | `sqflite` session history |
| Settings | Defaults, daily goal, auto-start, vibration |
| Pages | Timer · History · Settings · How to use · Benefits · About |
| Branding | Custom app icon, logo, native splash |

---

## Screenshots

### Splash & branding

<p align="center">
  <img src="docs/screenshots/splash.png" alt="Splash screen" width="260" />
</p>

### Main screens

| Timer | Settings |
|:---:|:---:|
| <img src="docs/screenshots/01_timer.png" alt="Timer screen" width="260" /> | <img src="docs/screenshots/02_settings.png" alt="Settings screen" width="260" /> |

| About | How to use |
|:---:|:---:|
| <img src="docs/screenshots/03_about.png" alt="About screen" width="260" /> | <img src="docs/screenshots/04_howto.png" alt="How to use screen" width="260" /> |

---

## Features

### Timer
- Start / Pause / Reset
- Switch between focus and break
- Circular progress ring + percentage
- Daily focus goal bar
- Auto-start next block (optional)
- Vibration when a round ends (optional)

### Session history
- Every completed round is stored in SQLite
- View focus and break history
- Clear history from the history screen

### Settings
- Default focus length
- Default break length
- Daily focus goal (minutes)
- Auto-start next mode
- Vibrate on complete
- Completion snackbar message

### Info pages
- **How to use** — step-by-step guide
- **Benefits** — why timed focus helps
- **About** — app info + developer contact

---

## Tech stack

- Flutter / Dart
- Material 3 UI
- `sqflite` + `path` + `path_provider`
- `shared_preferences`
- `url_launcher`
- `flutter_launcher_icons`
- `flutter_native_splash`

---

## Project structure

```text
lib/
  main.dart
  theme/app_theme.dart
  models/focus_session.dart
  database/focus_database.dart
  services/settings_service.dart
  screens/
    timer_screen.dart
    history_screen.dart
    settings_screen.dart
    how_to_use_screen.dart
    benefits_screen.dart
    about_screen.dart
  widgets/
    timer_ring.dart
    app_drawer.dart
    brand_logo.dart
assets/branding/
  app_icon.png
  logo.png
  splash.png
docs/screenshots/
```

---

## Requirements

- Flutter SDK (stable)
- Android Studio
- Android device or emulator (USB debugging enabled for a physical phone)

---

## Getting started

### 1. Open the project

```bash
cd focus_timer
flutter pub get
```

Android Studio → **File → Open** → select the folder with `pubspec.yaml`.

### 2. Run on emulator / phone

```bash
flutter devices
flutter run
```

### 3. If `flutter run` crashes on Windows (DartWorker)

Build an APK and install with `adb` (works well on Oppo / USB):

```bash
flutter clean
flutter pub get
flutter build apk --debug
adb devices
adb install -r build/app/outputs/flutter-apk/app-debug.apk
```

### 4. Java / Gradle notes (Windows)

If you see Java/Gradle incompatibility errors, point Flutter to Android Studio’s JDK:

```bash
flutter config --jdk-dir="C:\Program Files\Android\Android Studio\jbr"
```

This project is configured for modern Flutter Android tooling:

- Gradle **9.5.0**
- Android Gradle Plugin **9.3.1**
- `android.builtInKotlin=false`
- `android.newDsl=false`

See [`FIX_JAVA_GRADLE.md`](FIX_JAVA_GRADLE.md) and [`RUN_ON_OPPO.md`](RUN_ON_OPPO.md).

---

## How to use the app

1. Open the menu (☰).
2. Pick a focus length (or set defaults in **Settings**).
3. Tap **Start** and work until the ring completes.
4. Take the break, then start another focus block.
5. Check **Session history** for saved rounds.
6. Read **How to use**, **Benefits**, and **About** anytime.

---

## Developer

| | |
|---|---|
| Studio | **RHproductions** |
| Email | [ranahassan007@yahoo.com](mailto:ranahassan007@yahoo.com) |
| GitHub | [@ranahassan007](https://github.com/ranahassan007) |

---

## License

This project is provided for learning and portfolio practice.  
You may use and modify it for personal / educational work with credit to **RHproductions**.

---

<p align="center">
  Made with Flutter by <strong>RHproductions</strong>
</p>
