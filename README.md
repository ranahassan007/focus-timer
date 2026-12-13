# Focus Timer (Flutter)

Complete Focus Timer app with:

- **Intervals** — 15 / 25 / 45 min focus, 5 / 10 min break  
- **State** — `StatefulWidget`, start / pause / reset, mode switch  
- **Progress UI** — circular ring + linear bar  
- **Database** — SQLite (`sqflite`) saves every completed round  
- **Settings** — defaults, daily goal, auto-start, vibration  
- **How to use / Benefits / About** — includes **RHproductions** and `ranahassan007@yahoo.com`  

## Important (Windows + Java 25)

If build fails with **Java/Gradle incompatibility**, run this once, then `flutter run` again:

```powershell
flutter config --jdk-dir="C:\Program Files\Android\Android Studio\jbr"
flutter clean
flutter pub get
flutter run
```

See [`FIX_JAVA_GRADLE.md`](FIX_JAVA_GRADLE.md) for details. This project uses Gradle **9.5.0**, AGP **9.3.1**, Kotlin **2.4.20**, plus `android.newDsl=false` / `android.builtInKotlin=false`.

## Open in Android Studio

1. Unzip this folder.  
2. Android Studio → **File → Open** → select the folder with `pubspec.yaml`.  
3. Wait for `flutter pub get`.  
4. Connect your Oppo (USB debugging on) or start an emulator.  
5. Click **Run**, or:

```bash
flutter pub get
flutter run
```


## How to use

1. Pick a focus / break length.  
2. Tap **Start**. Progress updates every second.  
3. When a round finishes, it is **inserted into SQLite**.  
4. Open the history icon to see all saved sessions.  

## Project map

```
lib/
  main.dart
  theme/app_theme.dart
  models/focus_session.dart
  database/focus_database.dart   ← SQLite
  screens/timer_screen.dart
  screens/history_screen.dart
  widgets/timer_ring.dart
```

## Push to GitHub (`ranahassan007`)

```bash
cd path/to/focus_timer
git init
git add .
git commit -m "Add Focus Timer with SQLite"
git branch -M main
git remote add origin https://github.com/ranahassan007/focus-timer.git
git push -u origin main
```

Create the empty `focus-timer` repo on GitHub first (no README).
